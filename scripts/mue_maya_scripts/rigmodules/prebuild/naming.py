import json
import re
from . import naming_settings

# アンダースコアの位置は前につけるの？後ろにつけるの？
# という問いに、suffix, prefix と答えているが、これはちぐはぐ。


class Naming:
    def __init__(self, json_path):
        with open(json_path) as f:
            self.naming = json.load(f)




    @property
    def left_token(self):
        return self.naming["side"]["token"]["left"]

    @property
    def right_token(self):
        return self.naming["side"]["token"]["right"]
    
    @property
    def token_style(self):
        return self.naming["side"]["token_style"]
    
    @property
    def left(self) -> str:
        
        if self.token_style == "none":
            return self.naming["side"]["token"]["left"]
    
        is_both = self.token_style == "surrounded"            
        is_before = self.token_style == "before"
        is_after = self.token_style == "after"
        if is_both:
            return "_" + self.naming["side"]["token"]["left"] + "_"
        if is_before:
            return self.naming["side"]["token"]["left"] + "_"
        if is_after:
            return "_" + self.naming["side"]["token"]["left"]
    

    @property
    def right(self) -> str:
        if self.token_style == "none":
            return self.naming["side"]["token"]["right"]
    
        is_both = self.token_style == "surrounded"            
        is_before = self.token_style == "before"
        is_after = self.token_style == "after"
        if is_both:
            return "_" + self.naming["side"]["token"]["right"] + "_"
        if is_before:
            return self.naming["side"]["token"]["right"] + "_"
        if is_after:
            return "_" + self.naming["side"]["token"]["right"]

    def is_left(self, name: str):
        token = self.naming["side"]["token"]["left"]
        
        if self.token_style == "no":
            return token in name
        
        is_surrounded = self.token_style == "surrounded"
        both_pattern = rf"(_){token}(_)"        
        if is_surrounded:
            return re.search(both_pattern, name) is not None
        
        is_after = self.token_style == "after"        
        if is_after:
            if re.search(both_pattern, name) is not None:
                return False
            pattern = rf"(_){token}($|(?=[A-Z]))"
            return re.search(pattern, name) is not None

        is_before = self.token_style == "before"            
        if is_before:
            if re.search(both_pattern, name) is not None:
                return False
            pattern = rf"(^|(?<=[a-z])){token}(_)"
            return re.search(pattern, name) is not None


    def is_right(self, name):
        token = self.naming["side"]["token"]["right"]
        
        if self.token_style == "no":
            return token in name
        
        is_surrounded = self.token_style == "surrounded"
        both_pattern = rf"(_){token}(_)"        
        if is_surrounded:
            return re.search(both_pattern, name) is not None
        
        is_after = self.token_style == "after"        
        if is_after:
            if re.search(both_pattern, name) is not None:
                return False
            pattern = rf"(_){token}($|(?=[A-Z0-9]))"
            return re.search(pattern, name) is not None

        is_before = self.token_style == "before"            
        if is_before:
            if re.search(both_pattern, name) is not None:
                return False
            pattern = rf"(^|(?<=[a-z0-9])){token}(_)"
            return re.search(pattern, name) is not None


    def replace_left_to_right(self, name):
        return name.replace(self.left, self.right)

    def replace_right_to_left(self, name):
            return name.replace(self.right, self.left)