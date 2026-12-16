# MUE_UEの開発・同期手順

このドキュメントはMUEの開発者向けです。通常のMUE利用者は、Git Hookの設定やsubtreeの同期を行う必要はありません。

## リポジトリの役割

| リポジトリ / パス | 役割 |
| --- | --- |
| [MUE_UE](https://github.com/wata-ma/MUE_UE) (`main`) | Unreal Engineプラグインの開発元 |
| `mue/unreal/MUE_UE/` | Git subtreeで取り込んだ配布用のプラグイン |

Unreal Engine側の変更はすべてMUE_UEリポジトリで行い、`main`へ反映します。`mue/unreal/MUE_UE/`は直接編集・コミットせず、MUE_UEからmueへの一方向の同期で更新します。mue側から`git subtree push`は行いません。

## 初回セットアップ

Git for Windowsを利用し、mueをGitでクローンしておきます。MUE_UEの取得には同リポジトリへのアクセス権が必要です。

mueのルートで以下を実行し、Git Hookを有効にします。

```powershell
git config --local core.hooksPath .githooks
git config --local --get core.hooksPath
```

`.githooks`と表示されれば設定完了です。この設定はクローンごとに必要です。すでに別の`core.hooksPath`を設定している場合は、既存Hookとの併用方法を確認してから変更してください。

pre-commit Hookは`unreal/MUE_UE`に対するステージ済みの変更（追加・編集・削除など）を検出し、通常のコミットを拒否します。ファイルの編集自体やGitHub上の操作を禁止する仕組みではなく、`--no-verify`などによる回避も可能です。誤操作防止のため、通常はHookを無効にしないでください。

## Unreal Engine側の開発と同期

1. MUE_UEリポジトリで開発し、変更を`main`に反映してプッシュします。
2. mue側で取り込み先のブランチに切り替え、必要な変更を先に取り込みます。
3. mueの作業ツリーがクリーンであることを確認し、ルートの同期バッチを実行します。

```powershell
git status --short
.\sync_mue_ue.bat
```

バッチはGit for Windowsに含まれるシェルで `sync_mue_ue.sh` を実行します。スクリプトはMUE_UEの `main` をfetchし、前回のsubtree同期以降のコミットメッセージを取得してから、`git subtree merge --squash --message` で取り込みます。

- 1コミットの場合: `UE: ` に続けて元のコミットメッセージ（本文を含む）を記録します。
- 複数コミットの場合: `UE: sync N commits` を件名にし、本文に各コミットの短縮SHA・件名・本文を記録します。
- 更新がない場合: 新規コミットは生成しません。

subtreeのSquashコミットと管理情報は従来どおり保持されます。前回の同期元が取得した履歴の祖先でない場合は、安全のため同期を中止します。

未コミットの変更や未追跡ファイルがある場合、Detached HEADの場合、またはsubtreeが存在しない場合は同期を中止します。正常な同期では必要に応じてローカルにsubtreeのコミットが生成されます。すでに最新の場合は新たな同期コミットは不要です。自動プッシュは行いません。

同期後は以下で変更を確認し、必要な動作検証を行ってからmueの対象ブランチをプッシュします。

```powershell
git status
git log -5 --oneline
git diff --stat 'HEAD@{1}' HEAD -- unreal/MUE_UE
```

最後のdiffは同期直後にHEADが実際に更新された場合に使用してください。

## 注意事項

- `mue/unreal/MUE_UE/`内で不具合を見つけた場合も、MUE_UE側で修正してから同期します。
- 同期に失敗した場合は`git status`で状態を確認してください。マージ競合が発生して中止したい場合は、マージ中であることを確認してから`git merge --abort`を実行します。安易にHookを無効化したり、配布側だけを修正したりしないでください。
- subtree同期の履歴を保持するため、統合ブランチをmueの開発ブランチへ取り込む際はsubtreeのコミットを保持するマージを使用します。squash mergeや履歴の書き換えでsubtreeの管理情報を失わないようにしてください。
- PythonのキャッシュやUnreal Engineの生成物など、配布対象でないファイルの管理はMUE_UE側の`.gitignore`で行います。すでに追跡されている不要なファイルはMUE_UE側で追跡を解除してから同期します。
