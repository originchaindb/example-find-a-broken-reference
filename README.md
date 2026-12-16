# Find a broken reference

**Camping equipment** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3110) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-broken-reference)

**Where does the trail directory stop making sense?** A campsite guide links each site to a nearby meeting point. A missing destination can leave a visitor with an instruction they can't follow.

Imagine following each arrow to another card on the same board. If the card is missing, the arrow hangs in the air.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-broken-reference.git
cd example-find-a-broken-reference
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | site | parent_site |
| --- | --- | --- |
| A | Hill | NULL |
| B | River | Hill |
| C | Dune | Wood |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.tents` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT site, parent_site
FROM unishop.tents
ORDER BY site;
```

Read the site names and their references. River leads to Hill, while Dune points to Wood.

### 2. Answer the question

```sql
SELECT a.site, a.parent_site
FROM unishop.tents a
JOIN unishop.tents b ON a.parent_site = b.site;
```

Match each destination back to the list. Only River finds its partner. Wood has no card and Hill has no outgoing reference.

```json
[
  {
    "a.site": "River",
    "a.parent_site": "Hill"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Add a Wood card and check which new pair appears. Keep the original list nearby so missing links stay visible.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
