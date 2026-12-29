import pandas as pd
import glob
import json
import os

def get_files(folder_path):
    return glob.glob(f'{folder_path}/*.txt')

def load_schema(schema_path):
    with open(schema_path, 'r') as file:
        return json.load(file)

def get_column_names(schemas, ds_name, sorting_key='column_position'):

    column_details = schemas[ds_name]

    columns = sorted(
        column_details,
        key=lambda col: col[sorting_key]
    )

    return [col['column_name'] for col in columns]

def load_data(file_path, column_names):

    return pd.read_csv(
        file_path,
        sep='|',
        names=column_names,
        header=None
    )

def save_to_json(df, file_name, folder='retail_db_json'):

    os.makedirs(folder, exist_ok=True)

    file_path = os.path.join(folder, f'{file_name}.json')

    df.to_json(
        file_path,
        orient='records',
        indent=4
    )

def process_data(source_folder, schema_path, output_folder):

    schemas = load_schema(schema_path)

    tables_files = get_files(source_folder)

    for file_path in tables_files:

        file_name = os.path.splitext(
            os.path.basename(file_path)
        )[0]

        column_names = get_column_names(schemas, file_name)

        df = load_data(file_path, column_names)

        print(f"Shape of {file_name} is {df.shape}")

        save_to_json(df, file_name, output_folder)

        print(f"{file_name}.json created successfully")