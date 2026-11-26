from dagster import asset

@asset()
def code_loc_1_asset1():
    return "code_loc_1_asset1"