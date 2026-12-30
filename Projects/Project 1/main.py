import argparse
from PythonFileConverter import process_data
if __name__ == "__main__":

    parser = argparse.ArgumentParser(
        description="Retail Data Engineering ETL Pipeline"
    )

    parser.add_argument(
        "--source_folder",
        type=str,
        required=True,
        help="Source folder containing text files"
    )

    parser.add_argument(
        "--schema_path",
        type=str,
        required=True,
        help="Path to schema JSON file"
    )

    parser.add_argument(
        "--output_folder",
        type=str,
        default="retail_db_json",
        help="Destination folder for JSON files"    
    )

    args = parser.parse_args()

    process_data(
        source_folder=args.source_folder,
        schema_path=args.schema_path,
        output_folder=args.output_folder
    )

    #We can use this Module argparse to get input at runtime..