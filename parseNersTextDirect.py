import re
import pandas as pd
import io
#
#
# def parse_nuclear_signals(text_content):
#     """
#     Parses a raw text file containing 406 sequentially numbered entries
#     into a structured pandas DataFrame.
#     """
#
#
#     pattern = re.compile(r'(?:^|(?<=\D))(\d{1,3})\.\s+')
#
#     matches = []
#     for match in pattern.finditer(text_content):
#         matches.append({
#             'number': int(match.group(1)),
#             'start': match.start(),
#             'end': match.end()
#         })
#
#     valid_entries = []
#     expected_number = 1
#
#     for m in matches:
#         if m['number'] == expected_number:
#             valid_entries.append(m)
#             expected_number += 1
#
#     if len(valid_entries) != 406:
#         print(f"Warning: Found {len(valid_entries)} sequential entries instead of 406.")
#         print(f"Stopped finding sequence at number: {expected_number - 1}")
#     else:
#         print(f"Successfully located all {len(valid_entries)} entries.")
#
#     # --- STEP 2: Extraction and Field Parsing ---
#     parsed_data = []
#
#     for i, entry in enumerate(valid_entries):
#         # Determine start and end indices for the text content
#         content_start = entry['end']
#
#         # The content ends where the NEXT entry starts.
#         # For the last entry (406), it ends at the end of the string.
#         if i < len(valid_entries) - 1:
#             content_end = valid_entries[i + 1]['start']
#         else:
#             content_end = len(text_content)
#
#         # Extract the full raw string for this entry (e.g., "27 January 2022: RU: R1: Medvedev: Note...")
#         raw_text = text_content[content_start:content_end].strip()
#
#         # Clean up newlines that might break sentences
#         raw_text = raw_text.replace('\n', ' ')
#
#         # Split by Colon
#         # Maxsplit is dangerous because the NOTE might contain colons.
#         # Instead, we split and map by index.
#         parts = [p.strip() for p in raw_text.split(':')]
#
#         # Default dictionary structure
#         row = {
#             'DATE': None,
#             'ENTRY NUMBER': entry['number'],
#             'W / RU': None,
#             'NERS CODES': None,
#             'ANNOUNCER': None,
#             'NOTE': None
#         }
#
#         # Parsing Logic
#         if len(parts) >= 1:
#             row['DATE'] = parts[0]
#
#         if len(parts) >= 2:
#             row['W / RU'] = parts[1]
#
#         if len(parts) >= 3:
#             row['NERS CODES'] = parts[2]
#
#         # The logic for Announcer vs Note:
#         # Standard: Date:Side:Code:Announcer:Note (5 parts, 4 colons)
#         # No Announcer: Date:Side:Code:Note (4 parts, 3 colons)
#
#         if len(parts) == 4:
#             # Case: No Explicit Announcer
#             row['ANNOUNCER'] = "N/A"  # Or leave None/Empty
#             row['NOTE'] = parts[3]
#
#         elif len(parts) >= 5:
#             # Case: Explicit Announcer Exists
#             row['ANNOUNCER'] = parts[3]
#             # If the note itself had colons, rejoin the rest
#             row['NOTE'] = ": ".join(parts[4:])
#
#         else:
#             # Fallback for malformed lines
#             row['NOTE'] = "Parsing Error: Format Unrecognized - " + raw_text
#
#         parsed_data.append(row)
#
#     return pd.DataFrame(parsed_data)
#
#
# # --- EXECUTION ---
#
# # 1. OPTION A: Load from your file (Uncomment the lines below to use real file)
# file_path = 'NERS.txt'
# with open(file_path, 'r', encoding='utf-8') as f:
#     full_text = f.read()
# #
# # # 2. OPTION B: Use the sample text provided in the prompt for demonstration
# # sample_text = """
# # 1. 27 January 2022: RU: R1: Medvedev: Russia has “the right” to use nuclearweapons in response to an existential threat, a right that makes it “possible toachieve various goals.”2. 7 February 2022: RU: R2: Putin: If Ukraine attempts to take back Crimea,European countries will be in conflict with Russia, which is a “leading” nuclearpower superior to “many” NATO countries in terms of “nuclear force.”3. 19 February 2022: RU: R3: Yearly nuclear exercise, normally held in autumn.4. 21-22 February 2022: RU: R6: Putin: Ukraine is seeking to acquire tacticalnuclear weapons, which would pose a “strategic threat” to Russia.5. 24 February 2022: RU: R2: Putin: Whoever tries to hinder Russia will faceconsequences “never seen” in history.6. 24 February 2022: RU: R2: Putin: Russia is “one of the most powerful nuclearstates” and “there should be no doubt for anyone” that a direct attack on Russiawould lead to defeat.7. 24 February 2022: W: W8: Biden: No US troops involved in the conflict, only todefend NATO.8. 24 February 2022: W: W1: Le Drian: NATO also has nuclear weapons.9. 26 February 2022: W: W8: Western states decide to only impose economicsanctions upon Russia and deliver military support for Ukraine.10. 27 February 2022: W: W4: Truss: Russia must be stopped in Ukraine.11. 27 February 2022: RU: R5: Belarus amended constitution to be able to hostnuclear weapons.12. 27 February 2022: RU: R2: Putin: Russian deterrence forces will be placed on“high combat alert.”13. 28 February 2022: RU: R8: Shoigu: High combat alert = more personnel.14. 28 February 2022: W: W1: Psaki: Announces additional support for Ukraine,but the United States can defend itself.15. 27 February 2022: W: W4: Borrell: Financial aid to Ukraine, but also militaryjets (MiGs).16. 28 February 2022: W: W2: US warning Russia against using tactical nuclearweapons.17. 28 February 2022: RU: R6: Zakharova: United States dreams of deployingnuclear weapons to Ukraine.18. 1 March 2022: RU: R3: Russian military exercises with nuclear submarines inthe Barents Sea and with mobile ICBMs in Siberia.19. 28 February & 1 March 2022: W: W8: Biden: US citizens have no reason to beafraid of nuclear war. US forces will not fight in Ukraine, only defend NATO.20. 1 March 2022: RU: R6: Lavrov: Ukraine had been seeking nuclear weapons andstill had nuclear technologies and delivery means – Russia had to respond to thisdanger.21. 2 March 2022: W: W8: Poland, Slovakia, Bulgaria, said NATO will not send MiGsto Ukraine.22. 2 March 2022: W: W8: United States reschedules Minuteman III test.23. 2 & 3 March 2022: RU: R8: Lavrov: Thought of nuclear war is on Western, notRussian minds. Zakharova: Russia will not use nuclear weapons first.24. 4 March 2022: W: W8: NATO foreign ministers reject the no-fly zone requestedby Ukraine.
# # """
#
# # Note: The sample only goes to 24, so the script will warn it didn't find 406.
# # When you use your real file, it should find all 406.
# df = parse_nuclear_signals(full_text)
#
# # Display result
# print("\nPreview of extracted dataframe:")
# print(df.head(10))
#
# # Export to CSV (You can change this to .xlsx if you install openpyxl)
# output_filename = 'NERS_DATABASE_edit.csv'
# df.to_csv(output_filename, index=False)
# print(f"\nData saved to {output_filename}")

datesDict = {
    "january" : "01",
    "february" : "02",
    "march" : "03",
    "april" : "04",
    "may" : "05",
    "june" : "06",
    "july" : "07",
    "august" : "08",
    "september" : "09",
    "october" : "10",
    "november" : "11",
    "december" : "12"
}


def fix_date(date):
    date_list = date.split(" ")
    # print(date_list)
    day = date_list[0]
    month = datesDict[date_list[1].lower()]
    year = date_list[2]
    return "/".join([day, month, year])


def clean_and_split_codes(entry):
    # Ensure entry is a string to avoid errors with NaN/float
    text = str(entry)

    matches = re.findall(r'[RW]\d+', text)

    # Logic: Get the first match for Code 1, second for Code 2
    code1 = matches[0] if len(matches) > 0 else entry  # Fallback to original if no code found
    code2 = matches[1] if len(matches) > 1 else 0  # User wanted 0 if empty

    return pd.Series([code1, code2])



data = pd.read_csv("NERS_DATABASE_EDIT.csv")
print(data.head())
data[['CODE1', 'CODE2']] = data['NERS CODES'].apply(clean_and_split_codes)
print(data.head())

#
# for index,row in data.iterrows():
#     # print(row["DATE"])
#     print(fix_date(row["DATE"]))

data['DATE'] = data['DATE'].apply(fix_date)
print(data.head())
data.to_csv("NERS_DB.csv", index=False)
