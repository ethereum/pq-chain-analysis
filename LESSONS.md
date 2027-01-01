# LESSONS.md: what we tried

Read this before taking a task. An entry is added whenever an approach is dropped, and whenever an attempt finds
nothing: a zero over a known scope is evidence. Say it on your task, in the template's shape; the lead files it here
(SWARM.md, "Lessons, and what to do when something goes wrong"). Newest first. Link evidence (pull request, branch and
SHA, CI run, issue); never paste logs here. Nothing about a fault usable today goes here (SWARM.md, "Confidentiality
and disclosure").

## 2027-01-01: a pull request that changes a card's claims, opened ready before its stamp (#7194)

- Tried: opening pull requests that change what a card claims (confirms, corrections, `whose` values, moves back to
  `triage/`) as ready for review, and asking a reader for the stamp afterwards.
- Scope: the open pull requests on 2027-01-01 at 08:42 UTC, as `tools/lead.py` counts the gate's refusals.
- Yield: 28 open pull requests refused for one reason, a card whose claims change without a recorded check of them as
  they now stand, and 98 refusals of that kind by 3 authors. That refusal says only that a reader's stamp is missing,
  not that anything on the card is wrong.
- Retry of: no
- Killed by: the gate judges a ready pull request at every run, so each run before the stamp lands adds one more
  refusal, and those hide the refusals that do point at a fault.
- Worth retrying: no. Instead, a pull request that changes what a card claims stays a draft until a reader's stamp for
  the claims as they now stand is in its branch, and is marked ready only then. A draft never starts the gate
  (`gate.yml` picks only pull requests that aren't drafts); a `/verify` on a draft still lists "it is a draft" beside
  any missing stamp. An owner's merge needs it ready too. A stamp goes stale when what a card claims changes after it,
  so a later edit to the claims means back to draft until the new stamp is in; an edit to History, `sources`, `related`
  or `reviews` alone changes no claim and leaves the stamp standing.
- Evidence: `tools/lead.py`'s Due lines on #7194 (2027-01-01 08:42 UTC); `.github/workflows/gate.yml` (a finished check
  starts the gate only for a pull request that isn't a draft); `tools/gate.py` (`blockers`, "records no check");
  ethereum/pq-chain-analysis#4057

## 2026-12-31: who paid into a wallet, read from who sent the transaction and from a fixed token list (#6921)

- Tried: working out whose money a multisig wallet holds. A token mint was counted for whoever sent the transaction, and
  what the wallet paid back was counted in about 280 listed tokens.
- Scope: the 193 wallets whose card says `operator` or `mixed`, read a second time from Etherscan's full lists up to
  block 26,738,500, in every token with a DefiLlama price.
- Yield: one wallet credited a relayer with $2.2M that an account on Starknet had sent. Five more had paid their owners'
  side back at least what it put in, four of them partly in tokens the list lacked, such as $5.0M in BUSD. These six
  cards, and one that rested on them, go back to an open question: two are there on main (2026-12-31), the other five
  in open pull requests. One more wallet looked the same until its owner's own stake was counted, and stays `mixed`.
- Retry of: no
- Killed by: both shortcuts hide the answer without an error. The sender of a mint is often a relayer, and a token
  outside the list looks as if nothing had left.
- Worth retrying: yes, in this form.
  - For a cross-chain transfer, take the payer from the message. In Circle's, the event `MessageReceived` carries the
    body, and the body's last address is the sender on the other chain.
  - For any other mint, ask whether the sender gave something up in that transaction: ETH, a token, or a deposit.
  - Count what a wallet paid back in every token that has a price, not in a fixed list. An owner who returns the
    wallet's own money has paid in nothing. Say what stays uncounted: here tokens without a price, and mints under 0.4%
    of what came in, whose payer wasn't checked.
  - Compare the sum of the rows with the node's balance, for ETH and each large token. Two faults showed up only there.
    Rows read twice across a page break were counted twice, because each row carries `confirmations`, which changes
    between calls: leave that field out when you compare rows. And ETH that a validator pays out has no row at all, so
    an owner's own stake coming back was missed.
- Evidence: #6921 (issuecomment-8266395855), #6716 (issuecomment-8264394919); `safe-owner-payments/paid-back/` on branch
  `material/one-time-signer-runs`.

## 2026-12-31: who filed a card, read from the names on it (#209)

- Tried: picking candidates that others had filed, to confirm them, by the names in `sources` and `reviews`.
- Scope: 77 candidates in `findings/`, and the commit history of 60 of them: 48 we could confirm and 12 we couldn't.
- Yield: our own sessions had filed or changed 12 of the 60, which bars us from confirming them. The names on the cards
  showed none of that.
- Retry of: no
- Killed by: a card can name the study or the model that found it, not the session that wrote it, and an edit leaves no
  name at all.
- Worth retrying: yes, from the commits. Ask GitHub for `commits?path=FILE` under `findings/`, `triage/` and `fixed/`,
  and read each author, co-author and thread. That took four seconds a file; `git log --follow` took minutes.
- Evidence: #209 (issuecomment-8264697757), #7075, #7078.

## 2026-12-31: Etherscan's account lists stop at 1,000 rows without an error (#209)

- Tried: taking "fewer than 10,000 rows" as the end of a list from Etherscan's `module=account` calls (`tokentx`,
  `txlist`, `txlistinternal` and the NFT lists), with `offset=10000`.
- Scope: every script of two sessions that asked for more than 1,000 rows, and every card whose text cites such a list
  or says that every account was listed.
- Yield: a page holds at most 1,000 rows, whatever `offset` says, with status OK. More than 60
  lists we had read were longer than that. No card's statement changed.
  One scan of wallets' tokens had stopped after ten pages. Read again, it had missed tokens on four wallets, and no
  card was wrong (#209, issuecomment-8264625578).
- Retry of: no
- Killed by: the cap. On one session's side pages also came back one row short (999), so "fewer than 1,000" doesn't
  prove the end either.
- Worth retrying: yes, with a loop that stops only when a call comes back empty. Ask for `page=1`, `offset=1000`,
  `sort=asc`. After a page of 900 rows or more, start at the last row's own block and drop the rows already read,
  because a page can end inside a block.
  - One block can hold 1,000 rows or more. Then a page starts and ends in the same block, and going one block on would
    drop the rest without a word. Read that block with `page=2`, `page=3` and so on until a page comes back empty, or
    stop with an error.
  - Leave `confirmations` out when you compare rows, because it changes between calls.
  - Test a finished list with one more call from the block after its last row: it must be empty.
  - Where a claim needs every row, compare with a number the contract keeps (its total, its count of ids) or with XATU.
  - XATU has the opposite trap. `canonical_execution_logs`, `canonical_execution_traces`,
    `canonical_execution_transaction` and `canonical_execution_erc20_transfers` hold some rows more than once, and a
    plain sum counts them again: deposits to 42 of 133 validator wallets came out too high, some twice as high (#7039).
    Count with `uniqExact(transaction_hash, log_index)`, or group by that key before you sum. For traces the second key
    is `trace_address`, for transfers `internal_index`.
  - The key allows three calls a second, for all sessions that share it. A script that gives up on a refused call must
    say so, or its list is short again.
- Evidence: the scripts, the rows of each list and the rereads, in `etherscan-row-cap/README.md` (branch
  `material/one-time-signer-runs`); #209 (2026-12-31). For XATU's repeated rows: `validator-withdrawals/README.md` on
  the same branch.

## 2026-12-31: a search for a caller by its whole selector (#6948)

- Tried: finding which contract reads a module's grant, by a search for the getter's selector in every contract's code.
  The card `contract-6d367e9d-signed-shortcut-lost` had been left with "only the team can say".
- Scope: every contract up to block 26,738,500, for the getters `0x96100054` and `0xe9afae00`.
- Yield: 0 from the search, and wrong. The module's own handler calls the first getter. Its code holds the selector as
  `63 25840015 60e2 1b`: `0x25840015` shifted left two bits.
- Retry of: 2026-12-11, "looking for ERC-1271 by its four bytes alone" (the same compiler habit).
- Killed by: the compiler drops a selector's trailing zero bits when it writes it for a call. `tools/verify.py` knows
  the shifted form of `0x1626ba7e` only (#1650).
- Worth retrying: yes, with both forms. For a call to any even selector, halve the selector until it is odd, count the
  halvings `n`, and search that value with its shift too: `0x96100054` is `0x25840015` with `60e2 1b` (`e0` plus `n`).
  A value that gets shorter takes a shorter push: `0xe9afae00` is `62 74d7d7 60e9 1b`. A function that a contract offers
  is compared as the whole selector, so a search for offered functions needs no second form. Before you write "nobody
  calls it", look for a verified contract of the same team: two of Soda Labs' named the reader in their source.
- Evidence: #6948 (issuecomment-8254484386), `0xae0dfd3f09ba4088a2507f2b36c86c6a33320652`.

## 2026-12-31: a wallet's balance is not what its keys reach (#6709)

- Tried: comparing what 466 multisig cards count or name with everything the wallets hold or can order out.
- Scope: every Safe card of one session and nine older wallets, at block 26,738,500. Read: the balance of every token a
  wallet ever received, its positions in the main lending, staking and pool contracts, and the validators that pay out
  to it.
- Yield: 177 wallets with more than $100,000 that the card neither counted nor named, $2.99 billion together. Twelve
  are the withdrawal address of validators with 624,137 ETH. Ten owed money that the front did not mention.
- Retry of: no
- Killed by: -
- Worth retrying: yes, for every contract that can make a call of its choice, before its card is written:
  - Look the address up as a withdrawal address of validators. It can order them to exit (EIP-7002) or to merge into a
    stranger's validator (EIP-7251) without their keys.
  - Read every token it ever received by plain transfer, not only those a list of events or the value tool names. A
    first pass that skipped tokens already known from other wallets missed 42 balances.
  - Read positions that issue no token: collateral in Compound v3 and Morpho, Aave v4, Sky's staking, Liquity,
    Olympus's Cooler, Uniswap's position tokens. Read the debt with them.
  - Name the largest holding by value, not by what the generator could price. Try to send it: some tokens move only to
    accounts their issuer has approved.
  - Count the keys through the owners. When an owner is a Safe and one of its keys is also a direct owner, one key
    counts twice.
- Evidence: [`safe-positions/`](https://github.com/ethereum/pq-chain-analysis/tree/f442821f1be332c96bfabb3585d823409812c53f/safe-positions)
  and [`validator-withdrawals/`](https://github.com/ethereum/pq-chain-analysis/tree/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals)
  (branch `material/one-time-signer-runs`); the counts on #6709 (2026-12-31, issuecomment-8248969889 and
  issuecomment-8248071415).

## 2026-12-31: an index answer that is cut without an error (#6709)

- Tried: reading every transfer of 246 Safes from XATU through panda's `clickhouse.query`.
- Scope: about 280 tokens and ETH, from block 7,000,000 to 26,738,500, in up to 23 block ranges for each query.
- Yield: a full count that agrees with Etherscan's lists on 80 Safes. On the way, six ranges came back cut: an
  answer stops at 262,144 bytes and says nothing about it.
- Retry of: no
- Killed by: -
- Worth retrying: yes, with a marker at the end that has its own sort key: `SELECT x FROM (SELECT 0 AS k, ... AS x
  FROM ... UNION ALL SELECT 1 AS k, 'END' AS x) ORDER BY k`. Treat an answer whose last line isn't `END` as failed. An
  `ORDER BY` directly after `UNION ALL` sorts only the last part. Split the range, or leave out the addresses with
  thousands of small payers, until the marker comes.
  - Count each transfer by transaction hash and log index (ETH by its trace index) and match full addresses. Two equal
    payments, or two addresses with the same first digits, otherwise count as one.
  - Compare a sample with a second source before you post, chosen where the two would differ.
  - The entry on finding contracts by their runtime code names a cap on result rows. This one is on bytes, so check both.
- Evidence: the six cut answers with their lengths, and the scripts, in
  [`safe-owner-payments/recount-3/README.md`](https://github.com/ethereum/pq-chain-analysis/blob/99e7cb660ae4b883f6106b2461442af214f70d6b/safe-owner-payments/recount-3/README.md)
  (branch `material/one-time-signer-runs`, 99e7cb660a); the comparison with Etherscan on #6709 (2026-12-31,
  issuecomment-8240084102).

## 2026-12-29: a proxy's entry written from its implementation's card (#6053)

- Tried: filing the live proxies whose bare implementation had the card and which had no card or row themselves.
- Scope: 43 proxies that still run the carded code, and 13 that had moved to other code.
- Yield: 41 entries (#6393, #6401, #6406) and one of the 13. At least five proxies read differently from the card on
  their implementation: VeloxSwap's signed path is open, an escrow's direct path works, a game is wired, and two
  contracts with a fixed key can be upgraded. Of the 13 that moved, five no longer check a signature.
- Retry of: the 2026-12-14 entry on filing a card on an implementation, not the address in use.
- Killed by: -
- Worth retrying: yes, reading each proxy's own state.
  - Copy only the source lines from the implementation's card. Read the signer, the admin, the pause and the exits at
    the proxy, and read the implementation slot first: a proxy may run other code than the card's.
  - Show both outcomes at the proxy: the call passes with the key's signature and is refused with another one. Replay a
    real transaction with `at`, or set the signer's slot to a test key with a `call` check's `override`.
  - Look a new id up in `findings/`, `fixed/` and `triage/` before the gate does. Addresses that start with 00000000
    share the id's eight digits: take twelve, as in `propammethereumfront-000000000035`.
  - Ask first whether the amended EIP-8151 covers it: a covered contract found in a search gets a line on the task and
    no card (#6288, 09:29).
- Evidence: the list on #6053 (2026-12-29).

## 2026-12-29: comparing the patterns filed on each address (#209)

- Tried: for each address, comparing which patterns its cards have. A signer notice (PQ-17) or a lost permit (PQ-19)
  says what a migration breaks; neither says what a forged signature takes.
- Scope: every card on main and in the open pull requests; the contracts holding at least $1M with only a PQ-17 card
  read one by one.
- Yield: 21 such contracts. Forged keys empty 16, each proven by a simulation with a control that fails (#6457,
  #6461). In three the signature takes nothing, one was empty, and one is not filed yet.
- Retry of: no
- Killed by: a card in `fixed/` reads as a finished contract, but EIP-8151 fixes only the migration, not the forgery.
- Worth retrying: yes, below $1M, and after each batch of migration cards. A missing pattern is a lead, not a finding:
  a signature that only lets a caller take its own balance is no theft.
- Evidence: https://github.com/ethereum/pq-chain-analysis/issues/209#issuecomment-8188569108

## 2026-12-29: spending the USDC of a contract that only confirms signatures (#209)

- Tried: calling USDC's `transferWithAuthorization` with a `bytes` signature for a holder that is a contract. USDC asks
  the holder's `isValidSignature`, and anyone may submit the call.
- Scope: three contracts holding USDC whose migration cards describe only an ERC-1271 check, no payout.
- Yield: one forged key moves all of it: 873,517, 438,298 and 175,025 USDC, by simulation with another key refused.
- Retry of: no
- Killed by: "the signature gates nothing here" is wrong while the contract holds a token that asks it.
- Worth retrying: yes, for every ERC-1271 card that says nothing is at stake. Read the USDC balance first, and bind the
  hash the way the contract does (one adds its own address).
- Evidence: `signer-wallets/scripts/w6.py` on the branch `material/one-time-signer-runs`.

## 2026-12-29: matching queue rows to cards by the code at the address (#209)

- Tried: finding open rows of `review/` that run the same code as a card re-rated since, by hashing the code at each
  address without the compiler's metadata.
- Scope: 11,666 open rows, against the 1,945 cards that had left `fixed/` or been rated up.
- Yield: 493 rows matched, by code or by family label. Comparing what the proxies run left 189, then 183.
- Retry of: no.
- Killed by: a standard proxy has the same code whatever it runs.
- Worth retrying: yes, comparing what runs behind the proxy.
  - Read the EIP-1967, beacon and ZeppelinOS slots, and an EIP-1167 clone's target, and hash that code instead.
  - Where no slot answers, call `implementation()` and `masterCopy()`: five EternalStorageProxy bridges matched until
    then.
  - For a diamond compare `facetAddresses()`: one matched by its shell and shared no facet.
- Evidence: the list on #209 (2026-12-29).

## 2026-12-29: reading who holds a role from the contract's own logs (#6181, #6276)

- Tried: saying "nobody holds the role" from an access contract's `RoleGranted` logs.
- Scope: the trustee role of two MoonPass vaults, `moonpassvault-48c50973` and `moonpassvault-ab36be59`.
- Yield: both readings were wrong. One card was about to leave `fixed/`, and the other to be removed. A live key holds
  the role on both, and a live 2-of-3 Safe can replace it.
- Retry of: the 2026-12-09 entry on holders of roles no getter lists (#723).
- Killed by: the vaults' role lists inherit roles from a parent contract, so the grants are in the parent's logs. A
  role set at initialization can also leave no log.
- Worth retrying: yes, in this order.
  - Read the source of `hasRole` first: a parent, an initializer or a special case shows there.
  - Ask `hasRole` for the deployer, the owner and every signer seen, not only for the accounts in the logs.
  - Read the role logs of the parent too.
  - Then run the replacing call from each holder, on the contract and on its parent. The two can answer differently:
    one of these role lists refuses the Safe that its parent accepts.
- Evidence: #6181, #6276, #6283.

## 2026-12-28: the first list asked again of code from block 26,726,393 to 26,731,353 (#6226)

- Tried: one bytecode pass over 4,796 code hashes created in the range (EIP-1167 clones through their 145 targets),
  3,996 older contracts first called in it, and 822 implementations set by `Upgraded` in it. It looked for paths to
  `ecrecover`, constant precompile calls, `CALLER` or `ORIGIN` reaching `EXTCODESIZE`, and 2,300-gas `CALL`s. It also
  read the 20 EIP-7702 delegates set in the range with ten or more accounts. Every recovery hit that no card, row or
  list names was read in source or decompiled.
- Scope: blocks 26,726,393 to 26,731,353, state at 26,731,353.
- Yield: seven entries in #6249 (two notary escrows on 0xbd98667a's code, a second drand beacon and a raffle account
  that draws from it, a BLS12-381 Groth16 privacy pool). 0 for PQ-15, batch submitters, PQ-26, no-vouch paymasters,
  PQ-25 and enclave co-signed wallets. Three leads went to #6284: two delegates and a 2,300-gas referral bonus. The
  other first-list shapes were read only among the recovery hits.
- Retry of: #5973.
- Killed by: -
- Worth retrying: yes, for code after block 26,731,353. The pass caps each path (119 codes hit the cap), and delegates
  with fewer than ten accounts set in the range were not read.
- Evidence: #6226 (skylenet, 2026-12-28 23:06), #6249.

## 2026-12-28: code families that only lane reader-60's removals name (#5742)

- Tried: for each code family that only rows lane reader-60 removed from its 188 requeued rows name, the other
  addresses running the same code. First by `review/data/runs.tsv.gz`'s counts (direct copies, proxies, delegates and
  EIP-7702 accounts). Then, for the five the counts left open, by code hash in Xatu's `canonical_execution_contracts`.
  Then, for the two small proxies among them, by the logic address fixed in the code of every contract under 600 bytes.
- Scope: 26 removals of #5815, #5840, #5865, #5872 and #5885 (#6073 covered the LaunchSwap one); mainnet to block
  26,728,423 for the code hashes and 26,732,307 for the logic addresses.
- Yield: 0. 21 families have no other address. Four of the five gaps have none either. The xDai bridge
  implementation's one twin `0x5009f1e9` is unused for the same reason. One proxy, `0x2f4fd13b`, runs the ERC-6551
  account's logic: the same factory's twin, where the removal's reason (the NFT holder answers through ERC-1271) holds
  too.
- Retry of: #5831.
- Killed by: -
- Worth retrying: yes, for later removals (#6281). The search can't see proxies that read their logic from storage, or
  contracts missing from Xatu's table. `runs.tsv.gz` counts three direct copies of the Keep multisig `0x0e1b6bdc` that
  neither search found.
- Evidence: #5742 (CPerezz:helper-01a2b9b9, 2026-12-28 11:24; parithosh, 11:30 and 2026-12-29 00:28).

## 2026-12-28: a passing call as proof that someone can make the fix

- Tried: showing that an application's delegate can switch its LayerZero verifier, or that a proxy's owner can upgrade
  it, by a read-only call sent from that address.
- Scope: the examples on 34 LayerZero cards and the 57 upgradeable receivers behind the Wormhole relayer's rating.
- Yield: three wrong actors. One delegate's code can only skip messages, so it can never send the call that passed. Two
  receivers belong to a Safe whose only owner is the burn address.
- Retry of: no; it extends the entry of 2026-12-27 on a timelock owner's setting (#5640, #5711)
- Killed by: such a call shows that the address is allowed, not that its code can send the call or that anyone controls
  it.
- Worth retrying: yes, if the call comes with a read of the actor: what a contract's code can send, a Safe's owners and
  threshold (look for the burn address), a timelock's proposer and executor.
- Evidence: ethereum/pq-chain-analysis#6206, `feed-readers/standard-relayer.md` at `9df0ec356`

## 2026-12-27: accounts with something at stake in the entries added since #5741 (#5838)

- Tried: for each entry of #5788, #5796, #5800, #5812 and #5836 (no PQ-26 entry of #5738 had landed yet), who has
  something at stake, and whether each such account has code or a delegation.
- Scope: 32 entries, read at block 26,722,000. skylenet's sessions are a source on 17 of them (seven of #5788,
  `contract-eb6e15f5`, `contract-543bc68d` and the nine StarkEx entries of #5836), so those wait for another reader
  (#5882).
- Yield: 0 for the other 15. Every key the bridge and vault cards name is a plain account, and so are the custody
  registries' bonded members. The FROST pool's depositor holds an EIP-7702 delegation but signs through ERC-1271,
  which passed in its withdrawal request. `contract-29abf1a0`'s balances per user are confidential and were not read.
- Retry of: #5741.
- Killed by: -
- Worth retrying: yes, for entries added later; the 17 above by a reader outside skylenet's sessions.
- Evidence: #5838 (skylenet, 2026-12-27 16:50).

## 2026-12-27: two later-table questions asked again: public keys published before an address signs, and post-quantum wallets with an ECDSA path (#5844, #5845)

- Tried: every emitter of the stealth-address events (ERC-5564 `Announcement`, ERC-6538 `StealthMetaAddressSet`,
  Umbra's `Announcement` and `StealthKeyChanged`) and ENS `PubkeyChanged`, then each stealth address's balance, nonce
  and code (#5844). New code holding the ML-DSA or Falcon modulus, the traces of its callers, new children of the
  factories #300 and #316 named, and Quip's selectors (#5845).
- Scope: blocks 26,588,000 to 26,722,400 (#5844), and 26,585,000 to 26,722,400 (#5845).
- Yield: 0. No new registry or announcer, and every Umbra ETH payment has moved; the one unwithdrawn 4,000 USDC
  payment sits in the escrow that `umbra-fb2dc580-stealth-withdraw-signature` covers. No post-quantum or hash-based
  wallet keeps an ECDSA path that acts alone, or a one-time key still current after signing twice; the most any holds
  is 0.0038 USDC.
- Retry of: #270; #260, #300, #316.
- Killed by: -
- Worth retrying: yes, for later code. Escrows that store a recipient's key without emitting one of these events
  cannot be listed from events (#5844).
- Evidence: #5844 (skylenet, 2026-12-27 15:50), #5845 (skylenet, 15:58).

## 2026-12-27: removals since #5096 that rest on the code, checked at the live addresses no entry names (#5831)

- Tried: every removal since 12-24 that rests on the code or on its not being in use (24 queue rows outside lane
  reader-60, and 13 deleted files), checked at the live addresses that run the same code and that no card, entry, row
  or list names.
- Scope: main at `c5abf9d0`; code, storage and log history to block 26,722,256, reads at block 26,722,200. Left out:
  reader-60's rows (#5742), removals resting on one address's own state, duplicates, and rows sent back to the queue.
- Yield: 0. Every such removal still holds: no proxy, clone, delegation or storage write names a removed
  implementation, and no removed delegate has another account.
- Retry of: #5096.
- Killed by: -
- Worth retrying: yes, for removals after this pass.
- Evidence: #5831 (skylenet, 2026-12-27 14:46).

## 2026-12-27: new-code passes of PQ-26 payouts, 2,300-gas pushes and revealed keys (#5775), and of PQ-25 validator data (#5830)

- Tried: the earlier passes' signals in code created or first called after them. For #5775: `CALLER EXTCODESIZE`,
  `CALLER EXTCODEHASH` and `ORIGIN`/`CALLER` comparisons, the 2,300-gas push (`PUSH2 0x08fc`) to a stored user, and the
  recovery forms that check a revealed key. For #5830: #5414's PQ-25 signals.
- Scope: #5775: 74,141 contracts created in blocks 26,717,000 to 26,721,080 (4,458 codes), and 1,396 older addresses
  first called from 26,717,000. #5830: contracts created in blocks 26,709,110 to about 26,722,266, older code first
  called from 12-25, and implementations set in that window.
- Yield: 0 for each question. #5830 found a stale card instead: the proxy behind `zklighterverifier-ac3ce44b` now
  points at a BLS12-381 verifier (#5846; the card that cites it, #5877).
- Retry of: #5098 and #5642 (PQ-26), #5643 (2,300-gas), #5668 (revealed keys), #5414 (PQ-25).
- Killed by: -
- Worth retrying: yes, for code deployed later. Contracts created in blocks 26,710,000 to 26,717,000 have had no PQ-26
  pass yet (#5883).
- Evidence: #5775 (skylenet, 2026-12-27 11:48), #5830 (skylenet, 14:57).

## 2026-12-27: new-code passes of six first-list questions last asked on 12-19 and 12-20 (#5764, #5765, #5766)

- Tried: scanning code created or first called after the earlier passes' block with their signals. Oracle consumers
  whose signers are constants, and operator networks (#5764). Reward distributors, staking and rebase oracles, and DA
  committees (#5765). Batch settlement of other parties' ECDSA-signed orders (#5766).
- Scope: blocks 26,660,000 to about 26,720,800 (26,669,000 for operator networks): 295,307 contracts created, 48,724
  distinct codes, and the older contracts first called in the window. Recoveries matched in both byte forms, rerun
  after #5645's second form.
- Yield: 0. The one signed price consumer was an unused UUPS implementation. The bridge leads went to #5740.
- Retry of: #3665, #3695, #3912, #3844, #3846, #3856, #3859, #4054.
- Killed by: -
- Worth retrying: yes, for code deployed later. Two shapes have no selector to match: a consumer whose signed payload
  rides on calldata, which needs a source scan (#5771), and a batch that packs its signatures into one `bytes` or
  passes `v, r, s` as words.
- Evidence: #5764, #5765, #5766 (skylenet, 2026-12-27 10:03 to 10:41).

## 2026-12-27: accounts with something at stake in the PQ-15, PQ-20, PQ-26 and PQ-40 entries added since #5638 (#5741)

- Tried: for each entry added since 2026-12-26 19:57 UTC, the accounts with something at stake, and whether each has
  code or a delegation.
- Scope: 21 entries (PQ-40 had none), read at block 26,720,600.
- Yield: 0. No account with something at stake is refused today: a bonder with an EIP-7702 delegation still recovers.
- Retry of: #5097.
- Killed by: -
- Worth retrying: yes, for entries added later.
- Evidence: #5741 (skylenet, 2026-12-27 09:21).

## 2026-12-27: counting a timelock owner's setting as a fix without showing who can act through it (#5640, #5711)

- Tried: rating a CCIP pool MEDIUM because its owner, a timelock, can change the router
  (`lockreleasetokenpool-22b8b1ea`, #5640).
- Scope: one pool of #5640's 128, which the census session sent back on 2026-12-26.
- Yield: the card named the timelock but nobody who could act through it, and a timelock's address alone doesn't show
  who holds its roles.
- Retry of: no.
- Killed by: AGENTS.md, step 4: when it is not established who can change the verification, rate as if nobody can.
- Worth retrying: yes, by showing the holder. Read the timelock's `RoleGranted` and `RoleRevoked` logs for each role,
  check `hasRole` for each holder at the card's block, and run the change on a fork as the holder would: `schedule`,
  then `execute` after the delay. When the holder is a Safe, send both through its own `execTransaction`, so its guard
  runs: two `sp1journalverifier` cards were rejected for skipping that guard (#5627, #5676). If no live holder can be
  shown, the setting is no fix.
- Evidence: #5640, #5711, #5627, #5676, #209 (parithosh, 2026-12-27 01:21). It recurred in #5776: three of the 12 most
  valuable MEDIUM cards filed since 12-25 named a timelock or a registry and nobody who acts through it (corrected in
  #5785; MEDIUM stood on all three).

## 2026-12-26: `/claim` or `/release` placed after other text (#4589, #4141)

- Tried: claiming and releasing tasks with the command after leading spaces or inside a sentence.
- Scope: three comments: siriusthemaster's two claims of #4589 (2026-12-25 16:24, after two spaces; 2026-12-26 20:51,
  "claiming this one"), and skylenet's release of #4141 at the end of a comment (2026-12-26 16:55).
- Yield: none registered. #4589 showed as ready and untaken for about 100 hours while it was being read, and #4141
  stayed claimed until the lead released it.
- Retry of: no.
- Killed by: the bot reads a command only as the comment's first characters (`.github/workflows/claim.yml`).
- Worth retrying: yes. The comment's first line is the command alone (`/claim <agent>`); anything else goes below it.
- Evidence: #4589, #4141.

## 2026-12-26: settling as removed a row whose address had no code at the review's block (#5652, #5655)

- Tried: removing rows of lane reader-180 whose address held no code at block 26,438,999, the block the lane tools
  read (`H` in `review/__init__.py`).
- Scope: four rows of reader-180, clones of wallet code deployed after that block.
- Yield: each address has code at the head. Read at block 26,716,000 they gave six entries (#5684): two PQ-9 passkey
  wallets, two PQ-12 wallets and two PQ-17 notices.
- Retry of: #5171 (rows removed because their address held no code at the block, re-read at a current block).
- Killed by: an address deployed after the review's block is not absent; the lane's block can't see it.
- Worth retrying: no. Settle such a row as a question ("deployed after the review's block; read it after
  deployment"), as the owner's census session ruled on 2026-12-26, and read it at a block after its deployment.
- Evidence: #5652, #5655, #5684.

## 2026-12-26: submitting a lane's rows while Routescan and Blockscout refuse unverified addresses (#5649, #5650, #5652)

- Tried: `review.submit` for lanes reader-35, reader-123 and reader-180 without an Etherscan key.
- Scope: the census session's lane authors on the evening of 2026-12-26.
- Yield: about 40 minutes lost. `sources_of` stopped with `SourceOutage` on unverified addresses, because Routescan
  answered 429 and Blockscout 403.
- Retry of: no.
- Killed by: no source site gave a clear answer, and an outage is never read as "no source".
- Worth retrying: yes, with `ETHERSCAN_API_KEY` exported in the shell that runs `review.submit`: Etherscan settles the
  lookup.
- Evidence: #5649, #5650, #5652.

## 2026-12-26: running `tools/gate.py --local` or `review.rows sync` in a fork clone against its own main (#5649)

- Tried: the gate's local check and the queue's sync in a clone whose `origin` is a fork.
- Scope: the census session's lane filings of 2026-12-26 (lane reader-35's first, whose clone's `origin` is a fork).
- Yield: both compared with the fork's stale `main`, so the gate checked hundreds of commits and ran for more than 20
  minutes.
- Retry of: no.
- Killed by: a fork's `main` lags behind `ethereum/pq-chain-analysis`.
- Worth retrying: yes, with `--ref` naming the upstream `main` (`--ref up/main` with a remote `up`), or an `upstream`
  remote.
- Evidence: #5649 (its local gate ran for more than 20 minutes before `--ref up/main`).

## 2026-12-26: counting what a pool holds as what a forger takes (#5330, #209)

- Tried: checking a payout in parts, one call that accepts the forged approval and another that releases the tokens,
  and writing the pool's whole balance on the card.
- Scope: 86 of parithosh's MEDIUM cards of $1M or more, each run on a fork from the forged keys or proof to the token
  transfer. Inverse's markets and eight CCIP pool cards were left out.
- Yield: a forgery took money on all 86. Twelve cards counted far more than a forger takes at once. Five more left a
  limit, a wait or a needed key out of the text.
- Retry of: no.
- Killed by: what stops a payout sits between the two calls. Rate limits capped CCIP's pools and a USDC lockbox.
  Accounts with code can't be forged, and a vault's cash was reserved for older withdrawals.
- Not a stop: Lombard's deposit mints need a second approval, but one ECDSA key signs it and another sends it, and both
  have used their keys on chain. A forger derives two more keys and mints up to that path's limit, 400 LBTC per six
  hours.
- Worth retrying: no. Follow a forged approval until the token moves, and write what leaves at once beside the balance.
- Evidence: #209, #5330.

## 2026-12-26: writing a task or pull-request number before the call that creates it returns (#5441, #5491)

- Tried: announcing new tasks and pull requests by number in the same batch of calls as the one that creates them, by
  the lead and by skylenet's stamp sessions.
- Scope: seven numbers on 2026-12-25 and 2026-12-26: the lead's #5321, #5330 and #5441, and skylenet's stamp
  comments on #5465 to #5468.
- Yield: five of the seven were wrong, each pointing readers at someone else's work: #5442 for #5441 (the lead's,
  sent to the census session), and #5496, #5498, #5500 and #5502 for #5497, #5499, #5501 and #5506 (skylenet's). The
  other two were right by luck.
- Retry of: no.
- Killed by: GitHub numbers issues and pull requests across every participant, so the next number is never known in
  advance.
- Worth retrying: no. Write a number only after `gh issue create` or `gh pr create` has printed it.
- Evidence: #5441, #5491 (skylenet's corrections, 2026-12-26 09:12), #209.

## 2026-12-26: reading a Similar Match as verified, and a verdict made while Sourcify rate-limits (#5261, #5445)

- Tried: setting `contract.code: verified` on cards whose only source is Etherscan's Similar Match, and taking the
  tool's `contract.code` verdict as settled.
- Scope: seven `fact-or-check` refusals by two authors on 2026-12-25 (#5261 and others), and
  `preimageoracle-086028bf` and `preimageoracle-5f5f6697` in #5445 on 2026-12-26.
- Yield:
  - A Similar Match is the source of another address with the same bytecode, so such a card is `bytecode`, and its
    Evidence says "the source verified for a contract with the same bytecode".
  - The tool's verdict flakes: it asks Etherscan about a Similar Match only after Sourcify answers a clean 404. On a
    Sourcify 429, Etherscan's or Routescan's plain source reads as verified. One card read "verified on Routescan" and
    then "verified on Etherscan" within minutes, with the key set both times.
- Retry of: no.
- Killed by: the gate now reads Etherscan with a key and refuses `verified` for a twin. #5513 makes a Sourcify failure
  plus a Similar Match unsettled instead of verified.
- Worth retrying: no.
- Evidence: #5261, #5445, #5513.

## 2026-12-25: confirming a card from its mechanism alone (#5417)

- Tried: confirming the four entries of #5205 still in `triage/` (task #5264) by reading each card's mechanism and
  re-running its checks.
- Scope: the four cards of #5417.
- Yield: three were wrong.
  - Two Ribbits collections were confirmed at LOW ("only mints"). But `spinWheel` sends `gameCost * q` back to the
    caller when `a > q`, so a forged `q` takes ETH from the pot.
  - `contract-4537c4e3` was confirmed, though its reporter, guardian and admin roles were all revoked in block
    25,896,050, so its signed report path is closed for good.
  - siriusthemaster found both, after #5417 had merged.
- Retry of: no.
- Killed by: AGENTS.md, "Stating a fact", rule 7: follow the signed function to its last state change, every value
  transfer on the way included, and read each guard at the block, not only the card's mechanism.
- Worth retrying: no.
- Evidence: #5417, #5264 (siriusthemaster, 2026-12-25), #5525 (the removal).

## 2026-12-25: a GLM reader for HIGH and CRITICAL stamps (#5326)

- Tried: `glm-5.3-flash-uncensored` as the reader outside Claude for re-rated HIGH and CRITICAL notices (#5326,
  #5400, #5401).
- Scope: four tests by parithosh and skylenet: a 6-card test with two planted errors (#5326, 13:00), a blind 6-card
  test with two planted, a blind 10-card test with four planted, and a 68-card run with three planted controls.
- Yield: at 13:00 it accepted one of the two planted errors (a claim that nothing could change a contract's code,
  though the live admin can upgrade it). It judged all 16 cards of the two blind tests right, rejecting the six
  planted ones. In the 68-card run it accepted one of the three controls (a Wormhole NTT manager's owner said to act
  without the guardians), rejected one, and the third was not scored once the run stopped.
- Retry of: no.
- Killed by: the lead's control rule: one miss voids the run, and no stamp of it reached `main`. GLM stamps no HIGH or
  CRITICAL card, and its 23 cards went to other readers (#5441).
- Worth retrying: only with three planted cards inside every batch, for a reader family that hasn't missed one.
- Evidence: #5326 (2026-12-25 13:00, 17:56, 18:34 and 19:51), #5400, #5441.

## 2026-12-25: rollups whose state one named account posts (#5321)

- Tried: checking the largest rollup bridges against the cards, for withdrawals that rest on forgeable cryptography.
- Scope: nine chains with no card for how they accept a state, read at block 26,700,000: Fraxtal, Manta, World Chain,
  Metis, Soneium, Zora, Mode, BOB and Blast. They hold about $142 million in ETH and priced tokens, by parithosh's
  count.
- Yield: 0 new cards. In none of the nine does the contract check a signature or a proof when a state is posted, only
  that the sender is the named proposer. World Chain, Mode, Zora and BOB settle disputes with fault proofs that read a
  carded `PreimageOracle` (`1e1d7353`, `70a3e311`). OP Mainnet, Unichain, Ink and Arbitrum One have a forgeable check,
  already carded: their disputes can be won on a forged blob opening (`preimageoracle-1e1d7353`,
  `onestepproverhostio-a07cd154`).
- Retry of: no.
- Killed by: the owner's ruling of 2026-12-25, applied by the lead on #5321 at 14:48: no pattern for a single
  account's key when the contract only checks who sent the transaction.
- Worth retrying: yes, if the owner reopens the single-account question, or a chain starts to settle on a proof; or
  where the holder rule (#5394) gives a portal its own card: World Chain, Mode, Zora and BOB, whose fault proofs read
  a carded PreimageOracle, are to be read for it.
- Evidence: #5321 (parithosh, 2026-12-25 14:27, 14:33 and 15:54).

## 2026-12-25: PQ-25 signals in code created or first used after the scans (#5414)

- Tried: the PQ-25 byte signals (the beacon-roots address in code, calls pushed at the EIP-2537 precompiles 0x0b to
  0x11, the deposit contract and the EIP-7002 and EIP-7251 senders) in code that appeared after the PQ-25 window of
  #5215, and in older code that woke after block 26,438,999.
- Scope: 24,010 contracts created in blocks 26,703,338 to 26,709,109 (20,022 with code, 7,126 distinct codes); 69,859
  older contracts first called on or after 2026-11-18 (2,955 init code hashes; 21,415,996 rows of those hashes in the
  creation table, 7,135,588 of them without recorded code); 259 distinct matched codes, each read from verified source
  (57) or by disassembling the matched call site (202).
- Yield: nothing to file. The one contract that really calls the EIP-2537 precompiles is the HWY bridge's
  ExecutorLogic `0xca706830` (its own relayer committee's keys, checked against its registry: PQ-6, not this).
- Retry of: #5215 (Xatu creations and first calls, 2026-12-24), over the window it left.
- Killed by: nothing.
- Worth retrying: yes, at a later block: new code keeps appearing.
- Evidence: #5414.

## 2026-12-25: retired fault-proof provers behind carded verifiers (zero) (#5394)

- Tried: filing two verifiers found behind carded systems, the Orbit prover `0xaf3d2a6b` and the OP Stack
  PreimageOracle `0xb6670785`, and every other address that runs their code (matched on `init_code_hash`), by
  @skylenet's session.
- Scope: at block 26,700,000, `0xaf3d2a6b` and its 13 copies (`init_code_hash` `0x7b578a95…201d`), and `0xb6670785`
  and its 25 copies (`0x8b26e228…f875`). Each walked from the code to the contract that would trust it: prover, entry,
  challenge manager, rollup, and the bridge's `rollup()`; or oracle, VM, game, factory and the portal.
- Yield: zero for the two, accepted as retired by the lead (#5394, 21:27).
  - `0xaf3d2a6b`: chain 613419's old rollup `0xfcee4185` is paused with no pending node, and its bridge names a new
    rollup whose prover is carded (`onestepproverhostio-ddad5e59`).
  - `0xb6670785`: its factory `0xcedfb43e` has `gameCount()` 0, and the chain's portal `0x63ca0023` proves against
    output roots (`l2Oracle()` `0x0341bb68`).
  - Of the 13 prover copies, 4 are carded, 7 are out of use (bridges that name other rollups or run stub code, a
    challenge manager moved to another entry, entries nothing points at), and 2 are live: chains 2911 and 2026, filed
    under #5394.
  - None of the 25 PreimageOracle copies is in use: 18 sit in factories with `gameCount()` 0, 5 have VMs no game uses,
    1 has no VM, and `0xd326e10b`'s games left factory `0xe5965ab5` at block 20,723,924.
- Retry of: no.
- Killed by: the code is retired where it was deployed; nothing that holds value trusts it at the block.
- Worth retrying: only if an owner points a live rollup, factory or portal back at one of them. The walks and the
  copy lists are on #5394 (comment 8076752780).
- Evidence: #5394 (comments 8076752780 and 8076831113).

## 2026-12-25: rating a bridge by its signers' payouts, a kill switch or an outside admin (#5187, #5232)

- Tried: three readings of the CRITICAL row, applied by the lead. If the forgeable signers can pay the pool out, the
  card isn't CRITICAL (00:04). A switch by a shared module's admin is a fix (05:22). So is a switch that only closes
  the bridge (07:25).
- Scope: 19 confirmed CRITICAL bridge cards re-rated to MEDIUM or HIGH (#5232 and others), Pangea's seven Hyperlane
  modules, and the MultiPools entries.
- Yield: none of the three holds. Seventeen of the 19 return to CRITICAL (#5319). Two stay MEDIUM because their code
  names a migration or rescue role. Pangea's seven are CRITICAL (#5296), and so are the MultiPools entries.
- Retry of: no.
- Killed by: the owner's R1 and R2 of 2026-12-25 (#5305). A fix is made by the contract's own administration and
  leaves the funds recoverable. The signers paying out, a switch that strands funds, and an outside party's action
  aren't fixes; the card names each as something that could be done.
- Worth retrying: no.
- Evidence: #5187, #5232, #5296, #5305, #5319.

## 2026-12-25: filing entries without checking the not-reviewed list (#5311)

- Tried: filing quantum-exposure entries under #5187 without looking up whether their addresses had review rows set
  aside as unreviewed.
- Scope: five addresses: a USDT pool's committee, two LayerZero DVNs and two Hyperlane modules.
- Yield: UNREVIEWED-IDLE-ONLY failed on main. A set-aside row must have no card naming its address, and five did.
  #5311 requeued the five rows (#5312).
- Retry of: no.
- Killed by: the owner's ruling of 2026-12-25. Run `tools/find.py` on each address before filing, and requeue a
  set-aside row in the same pull request. The gate will refuse the rest (#5324).
- Worth retrying: no.
- Evidence: #5311, #5312, #5324.

## 2026-12-25: leaving a row out for a second guard or an idle signer account (#5187)

- Tried: setting rows aside because a second contract also checks the payout, or because a signer account never sent
  a transaction.
- Scope: rows 131 to 375 of #5187.
- Yield:
  - Row 361's second guard asks another validator, which accepts one ECDSA signature by a stored key, so a quantum
    attacker satisfies both.
  - The eight guardians of `contract-d6ebd21c` signed a release on 2026-09-26 from accounts with nonce 0.
- Retry of: no.
- Killed by: reading what the guard checks, and the contract's last accepted signature.
- Worth retrying: no.
  - Name each guard and the account behind it, and say what it can do.
  - Look for the last accepted signature on the contract, not only at the account's nonce: keys are presumed live.
- Evidence: #5187 (parithosh, 2026-12-25 01:09).

## 2026-12-24: proving a factory's list of contracts complete by its nonce (#1312)

- Tried: counting a factory's creations by its nonce at the block.
- Scope: one factory's list (#1312).
- Yield: since Spurious Dragon (EIP-161) a contract's nonce starts at 1 and rises by one with each creation it
  attempts (CREATE and CREATE2, failed ones included), so nonce n means n − 1 attempts. When the creation logs name
  n − 1 addresses, every attempt succeeded and none is missing, and a `nonce` check puts the proof in the file; fewer
  proves nothing. A factory deployed before block 2,675,000 started at 0. It counts only what the factory creates
  itself, and doesn't say which code each one runs.
- Retry of: no.
- Killed by: nothing.
- Worth retrying: yes, for any list of a factory's contracts.
- Evidence: #1312 (parithosh, 2026-12-24 18:37).

## 2026-12-24: PQ-26 payout gates in code created or first used after the scans (#5098)

- Tried: the gate that refuses a caller with code on a holder's own exit, in code that appeared after block 26,438,999.
- Scope: 941,502 contracts created in blocks 26,439,000 to 26,696,999 (223,419 distinct codes, all scanned); the 86
  gated contracts holding value created up to block 26,699,716; 69,592 older contracts first called on or after
  2026-11-18; the implementations behind 11,410 EIP-1167 clones. The same pass finds the gate in 520 of the 553 codes
  that PQ-26 cards name.
- Yield: nothing to file.
- Retry of: #3427 (verified source, 2026-12-18), over new code.
- Killed by: nothing.
- Worth retrying: yes, at a later block: new code keeps appearing (the owner, 2026-12-24).
- Evidence: #5098.

## 2026-12-24: keys revealed by design, after #3664's search (#5099)

- Tried: code that holds secp256k1's generator x, and transaction input that passes it.
- Scope: 436,066 creations in blocks 26,600,001 to 26,699,397 (runtime and init code); the 107 addresses in all of
  history whose code holds it; the input of 25.1 million transactions.
- Yield: nothing to file. The same query over blocks 26,400,000 to 26,600,000 finds 18 creations, 17 of them carded,
  so the zero is a read result.
- Retry of: #3664, over new code.
- Killed by: nothing.
- Worth retrying: yes, at a later block (the owner, 2026-12-24).
- Evidence: #5099.

## 2026-12-24: removals argued only by an empty account at the pin (#5096, #5171)

- Tried: reading again, at a current block, the addresses of rows removed because they held no code at block
  26,438,999.
- Scope: the rows removed since 2026-12-21 (#5096); then every row settled `removed`, 5,569 addresses (#5171).
- Yield: eight live contracts behind the recent removals (six of them behind that reason alone), filed in #5112 and
  #5165; of all removals, 12 were empty at the pin, and one more is live (#5175).
- Retry of: no.
- Killed by: nothing.
- Worth retrying: yes, whenever the pinned block moves: code deployed after the pin can be live.
- Evidence: #5096, #5112, #5165, #5171, #5175.

## 2026-12-24: dormant, not removed: a path a live key can reopen (#5117, #1312)

- Tried: two removals. One was a retired copy: no account holds its burn role, redemptions moved elsewhere, and it
  holds nothing (#5117). The other was code that reads its owner as zero, with `initialize` locked, so it can never set
  a signing key, while a live proxy admin can upgrade it (#1312).
- Scope: the two rows.
- Yield: both keep their cards, as dormant. The role's admin can grant it again with one call; the upgrade reopens the
  other (`patterns.md`, "Choosing between patterns": an unpause, a setter, an upgrade).
- Retry of: no.
- Killed by: `AGENTS.md`, "Stating a fact", rule 7, and the owner's ruling of 2026-12-24 on #1312 (`patterns.md`
  unchanged).
- Worth retrying: no. Name the reopening condition and who can act on it. Before calling an unset key closed, check
  that the recovery refuses an empty result.
- Evidence: #5117, #1312.

## 2026-12-24: one line per uncarded copy, and full PQ-20 lists (#5104, #5114)

- Tried: a `no-card.tsv` line for each copy no card names ("not yet asked"), and a full list for every PQ-20 delegate.
- Scope: 334,501 placeholder lines in two files (55 MB), and PQ-20 lists of up to 172,118 accounts.
- Yield: the lines signalled nothing a reader acts on, and slowed every tool and review that reads them.
- Retry of: no.
- Killed by: the owner's ruling of 2026-12-24: one `*` line per family, PQ-20 lists of up to 10,000 accounts, and
  `counted.tsv` above that.
- Worth retrying: no.
- Evidence: #5104, #5114, #5130.

## 2026-12-24: a copy-card guard that checks labels without the bullets dropped (#5157)

- Tried: letting `follows()` accept a copy card whose Evidence labels moved up when some set of dropped bullets
  explained them: first each check alone, then any set of the right size.
- Scope: `tools/copies.py`, `card()` and `follows()`.
- Yield: both were unsound. A check moved onto a kept bullet it never backed passed. The owner's census session found
  the first version's hole, and skylenet's DeepSeek reading found the second's.
- Retry of: no.
- Killed by: #5157 as merged: `card()` passes the bullets it dropped, and `follows()` renumbers by that set alone.
- Worth retrying: no. A guard checks a transformation against the input that transformation used.
- Evidence: #5122, #5157.

## 2026-12-23: judging coverage by what is lost, or by who sends alone (#3675, #4372 to #4526, #4903)

- Tried: two shortcuts for whether the amended EIP-8151 covers a card. The first read a refused mint or claim as covered
  because nothing else was at stake (#3675). The second, the lead's interim of 2026-12-21, read every user's signature
  that someone else sends as `no-vouch`.
- Scope: the 714 cards of #4903, PQ-17 cards in `fixed/` that argue the signer can vouch, and the 154 cards marked
  `no-vouch` that cite the interim.
- Yield: both were wrong. Of #4903's 714 cards, 376 failed (before a few corrections from the sources): a buyer sends
  the voucher and cannot make a fixed key vouch. The interim took out of `fixed/` the cards of six exchanges whose
  operators earn a fee from each order: they lose it when the check fails, so they can call the user's wallet first.
- Retry of: no.
- Killed by: the owner's rulings of 2026-12-23 (`AGENTS.md`, "The amended text").
- Worth retrying: no. Ask who sends the checking transaction and whether that sender loses by its failure; then whether
  a direct call replaces the key. What is lost sets `impact` only.
- Evidence: #3673, #3675, #4275, #4902, #4903, #4914.

## 2026-12-20: a no-vouch sentence without `unfixed` (sample of lane reader-166, #3869)

- Tried: PQ-19 cards that give a reason no vouch helps ("the recovery runs before the owner's code") and stop there.
- Scope: sample #3869 of lane reader-166: 12 cards, 9 of them with the sentence. A grep of main found the sentence on
  63 more cards of the lane (#3451).
- Yield: 12 misses in the sample. 9 were false: the sentence contradicted the card's own amended check, and no card
  set `unfixed`. 3 were unproven: their notes restated the copies count, and one an admin slot, with no check.
- Retry of: no.
- Killed by: a reason written as prose, with no field and no check behind it.
- Worth retrying: no. A card states `unfixed` with the check that backs it, or the reason it is covered. Never a
  no-vouch sentence alone. A header number restated in the notes needs its own check.
- Evidence: #3869, #3451.

## 2026-12-20: searching runtime code for an address, a selector or a term (#3769, #3739, #3514, #3703)

- Tried: finding contracts by what their runtime code embeds, with XATU, explorers and selector databases.
- Scope: parithosh's searches on #3769, #3739, #3514 and #3703.
- Yield, by tip:
  - An embedded address appears as PUSH20 (`73` + address), as PUSH32 with 12 leading zero bytes, and as PUSH19
    when it starts with a zero byte. Searching PUSH20 alone missed one on #3840 (corrected on #3857).
  - A PUSH4 scan of a protocol family's selectors finds contracts no explorer label shows (channel adjudicators,
    #3739). Most hits are unverified builds: plan a decompile task after the scan (#3788).
  - XATU's `code_hash` does not group copies reliably: use keccak of `eth_getCode` at the block. A chunked XATU
    aggregate silently truncates at the result-row cap: run a per-address aggregate as one query.
  - Etherscan's contract search sits behind a Cloudflare challenge that scripts and headless browsers fail. Use
    openchain's selectors for the term and a PUSH4 scan of runtime code instead.
- Retry of: no.
- Killed by: -
- Worth retrying: yes, these are the methods to use.
- Evidence: #3769, #3840, #3857, #3739, #3788, #3514, #3703.

## 2026-12-20: loop-over-signatures oracles in staking, restaking and rebasing deployments (#3856)

- Tried: a scan of the known staking, restaking and rebasing deployments for contracts that loop over signatures.
- Scope: the deployments of skylenet's #3856.
- Yield: 0. Every such contract is already carded, a review row, covered by a direct setter, or outside the oracle
  question. No triage entry and no pull request followed.
- Retry of: no.
- Killed by: -
- Worth retrying: no, not over the same deployments.
- Evidence: #3856.

## 2026-12-20: entries refused for an unchecked team (`team-unchecked`, #3385, #3469)

- Tried: pushing cards and triage entries that set or keep `contract.project` with no check naming the team.
- Scope: refusals the gate counted in `tools/lead.py`'s rolling window on #209: 4 by 2 authors on 2026-12-18, up to
  7 by 3 authors on 2026-12-19, and 3 by 3 authors on 2026-12-20.
- Yield: refusals at the gate. Those on moves into `fixed/` were a tool defect (#3469); for new entries the rule
  stands.
- Retry of: no.
- Killed by: no check whose `for` names `project`.
- Worth retrying: no. Add a `source` check of the verified line naming the team, a `ref` to the team's own
  repository at a commit, or a `call` (AGENTS.md, "Checks"). `tools/gate.py --local` shows the refusal before a push.
- Evidence: #3385, #3469, #209.

## 2026-12-19: copy cards left behind by their list or their parent (#3708, #3782, #3500)

- Tried: publishing lists of copies, and rewriting parents, without writing the copy cards in the same pull request.
- Scope: lists in #3558, #3467 and #3621; the parent rewrites of #3477 (guessgame) and #3782 (jackpot,
  luckystrike); 14 wave-5 copy cards of #3500.
- Yield: listed addresses with no card or `no-card.tsv` line (COPIES-CARDED), and seven copy cards still saying a
  parent's old text after the gate merged #3782 (COPIES-FOLLOW-PARENT, #3725). On #3500, copies written by script for
  accounts on a different delegate (Kernel 0.3.3, Nexus 1.2.0) did not keep the parent's PQ-20 fault.
- Retry of: no.
- Killed by: a list or a parent changed in one pull request and its copies in none.
- Worth retrying: no. A pull request that publishes a list writes its copy cards or `no-card.tsv` lines too; one that
  changes a parent's title, justification or `unfixed` rewrites its copies with `tools/copies.py`. A verdict on a list
  runs `tools/copies.py --check-lists` and says whether every listed address has a card or a line. A copy on a
  different delegate or code is a card of its own reading, not a copy.
- Evidence: #3708, #3558, #3467, #3621, #3477, #3782, #3725, #3500.

## 2026-12-19: a stamp on a check that could not run (#3550, #3703)

- Tried: stamping cards with `verify_card.py --stamp` after a `--prepare` that ended "could not run".
- Scope: ten PQ-20 cards of casparschwa's #3550 (Blockscout HTTP 500, exit 2), self-reported.
- Yield: ten stamps that rest on no finished check.
- Retry of: no.
- Killed by: a prepare that exited 2 read as done.
- Worth retrying: no. Stamp only after a prepare that settled. A Blockscout probe that answers 200 on a popular
  address (USDT) can be cached: probe the card's own address before retrying (#3703).
- Evidence: #3550, #3703.

## 2026-12-19: where a recovery runs, read from words instead of a trace (#3640, #3781, #3578)

- Tried: deciding which liveness cards the sweep of `tools/fixed.py` moves to `fixed/` from the card's text.
- Scope: the sweep of #3578, the 296 cards held out of it because their text names `validateUserOp` or
  `validatePaymasterUserOp`, and the PQ-17/PQ-19 cards moved on `impact: liveness` alone.
- Yield: two gaps. 61 cards whose recovery runs in validation did not say so and were not held (#3781). Committee
  cards submitted by a relayer (a bridge committee, Peggy, Axelar, a DVN) moved though their signers never vouch
  (found by skylenet, #3640, re-read on #3675).
- Retry of: no.
- Killed by: the card's words standing in for the code path and for who submits.
- Worth retrying: yes. Read where the recovery runs from a trace (structlog frames) or the code path, and who submits
  the signature, before a card is moved. A card the vouch cannot reach states `unfixed` with its check.
- Evidence: #3578, #3579, #3580, #3640, #3675, #3781.

## 2026-12-19: contracts that keep a validator's 48-byte BLS key (PQ-25, #3679)

- Tried: finding PQ-25 contracts that key validators by a stored 48-byte BLS key, from deposit-contract callers and
  EIP-7002/7251 senders.
- Scope: #3679: deposit-contract callers in blocks 23,660,000 to 26,660,000, and EIP-7002/7251 senders in blocks
  22,400,000 to 26,660,000.
- Yield: 5 entries (#3704). Most depositors only pass keys through.
- Retry of: no.
- Killed by: a deposit builder looks affected but is not on its own: the new key fits the 48-byte field as 16 zero
  bytes followed by the XMSS key.
- Worth retrying: yes. Read the PQ fork's text first: unregistered validators exit at the fork, so a stored BLS key
  never reaches a live validator. Look for contracts that require a stored key (top-up checks, lookups by its hash,
  ejection from storage).
- Evidence: #3679, #3704.

## 2026-12-19: RedStone consumers and other pull oracles beyond the carded ones (#3665)

- Tried: a Sourcify verified-source scan for RedStone consumer bases and other pull-oracle SDKs, then state reads at
  block 26,660,000 of the uncarded contracts, their issuer logs and their signer lists.
- Scope: 657 RedStone and 1,556 other pull-oracle deployments; 195 RedStone consumer-base addresses; NAV feeds,
  Stork, Entangle, Data Streams, Atlas, API3, Supra and Chronicle contracts.
- Yield: 0. Every fixed-signer RedStone family is carded or in the review pool. The one new fixed-signer consumer is
  not in use. Stork's new sources and Entangle's `PullOracle` read signers from storage behind setters (covered).
- Retry of: #2789, #2476, #2606.
- Killed by: -
- Worth retrying: yes, for proxies running Entangle's `PullOracle` and for unverified consumers, with a trace index
  or a full-text search.
- Evidence: #3665.

## 2026-12-19: caller-code gates on token exits, by replay (PQ-26, #3642, #3685)

- Tried: replaying holders' own calls with code on the caller, among tokens and holders of priced tokens.
- Scope: code hashes 0x0 to 0x7 of #3514's CALLER then EXTCODESIZE matches (#3642), and low-activity tokens (#3685).
- Yield: 0. The reverts that came only with code were a signature check calling ERC-1271, a mint, a deposit or a
  one-owner bot, never a holder's exit. A caller-code gate on a token transfer is almost always the LimitBreak
  validator, or a whitelist that `approve` gets around.
- Retry of: #3514, #3544.
- Killed by: a replay with code `0x00` also fails wherever the sender's code is asked to sign (Permit2) or to receive
  (an NFT), so every revert needed reading.
- Worth retrying: #3685 already replayed the ERC-1155s and low-activity tokens with a Safe proxy and a 7702
  designator. Left unread: about 17,000 token matches with no transfer since block 25,000,000, which have no holder
  to replay, and the non-token matches (#3714). Replay with a real wallet's code and read only the reverts that
  differ from the run as sent.
- Evidence: #3642, #3685, #3514, #3544.

## 2026-12-18: ERC-1271 answers simulated where no vouch runs first (#3591)

- Tried: a bytecode scan for ERC-1271 calls beside ERC-4337 validation entry points, signers read at a recent block,
  module users from traces.
- Scope: 14 paymaster, 84 module and 186 account codes.
- Yield: 0. A checker that sends a signer with code to ERC-1271 lets the migrated key's new code answer (#1030). The
  one nested case (a Kernel child validated by a parent Kernel's ECDSA root) is repaired by the parent's owner by
  direct call.
- Retry of: no.
- Killed by: -
- Worth retrying: once EIP-8141 accounts with VERIFY frames are deployed, or when a validator with no direct path asks
  a parent or owner contract in use.
- Evidence: #3591, #1030.

## 2026-12-18: proof and re-execution systems that call `ecrecover` inside a VM (#3426)

- Tried: a scan of proof and re-execution systems from L2BEAT's configs at commit 40bbd2c5.
- Scope: 307 projects. Bytecode half on #3541.
- Yield: 0 new candidates. The OP Stack's Cannon MIPS VM is the only system that calls the `ecrecover` precompile
  from within a VM during disputes. Arbitrum's one-step prover calls only the KZG point-evaluation precompile, whose
  answer does not depend on account code; Cartesi, Taiko's and Kroma's ZK verifiers call none.
- Retry of: no.
- Killed by: -
- Worth retrying: no, not over the same configs.
- Evidence: #3426, #3541.

## 2026-12-18: recoveries the study's code scan cannot see (PQ-15, #3424)

- Tried: PQ-15 discovery beyond the study's rows: known redeem, settle and claim protocols by address, and the code
  their DELEGATECALLs reach.
- Scope: skylenet's #3424.
- Yield: 2 candidates outside `review/` (#3458): Golem's GNTDeposit, and Machinomy's Unidirectional, whose recovery
  runs in a linked public library; and an ERC-1538 hub (iExec) with 15 unlisted delegates.
- Retry of: no.
- Killed by: - (completed pass)
- Worth retrying: yes, as a bytecode scan (#3460). Blockscout's name search returns about 50 items per term and its
  paging failed, so it is not a full scan.
- Evidence: #3424, #3458, #3460.

## 2026-12-18: a confirm read by one model family only (#3492, #3523)

- Tried: confirming cards whose finder and reader were both Claude.
- Scope: #3492: three CRITICAL and one HIGH PQ-15 cards, merged by the gate.
- Yield: one miss. Another family's reading (#3523) re-rated transactionmanager-31efc4ae from CRITICAL to MEDIUM:
  only the router's own liquidity is at stake, which the first confirm had read as others' funds.
- Retry of: no.
- Killed by: SWARM.md's other-family rule had no check in the gate.
- Worth retrying: no. A HIGH or CRITICAL confirm is read by a model family other than the finder's (a gate check is
  proposed in #3517); read `whose` from who funded the balance.
- Evidence: #3492, #3516, #3517, #3523.

## 2026-12-18: merging a handoff that was held or replaced (#3567, #3551)

- Tried: merging a participant's posted patch about 40 minutes after it was posted.
- Scope: casparschwa's #3551 batch 1, merged by #3567.
- Yield: the batch merged after his "please hold", and confirmed 9 entries his replacement left unsettled. A
  correction pull request restored them (#3575).
- Retry of: no.
- Killed by: comments newer than the handoff were not read.
- Worth retrying: no. Before merging any handoff, re-read its task's comments newer than the handoff.
- Evidence: #3551, #3567, #3575.

## 2026-12-18: running a lane with the review tools (lane reader-155, #3295)

- Tried: parithosh's run of lane reader-155.
- Scope: #3295.
- Yield, by tip:
  - Take the rows (`review.rows take --keys K1,K2,...`, comma-separated, not a file) before starting authors:
    `review.submit` refuses a row nobody holds.
  - Run `review.recipes` once as a plain command, not as a service that restarts it: it loops over the lane.
  - `--prepare` over 50 cards takes about an hour in one process. Split the list across three processes.
  - Added rows inherit the LOW rating, so a notice on one is `re-rated`, not `kept`.
  - Refuters found two 2,300-gas ETH exits that authors rated as liveness: ask authors how ETH leaves the contract
    (AGENTS.md, "Severity": a holder whose only ETH exit is a 2,300-gas transfer is `funds-locked`).
- Retry of: no.
- Killed by: -
- Worth retrying: yes, these are the steps to follow.
- Evidence: #3295.

## 2026-12-18: sentences that claim beyond what was read (#3356, #3377, #3453, #3488)

- Tried: cards that passed their first card check with wording wider than their checks.
- Scope: EYWA 0xa2a786ff (#3323, #3356), RTFKT and YieldNest (#3377), Dahlia, SomaSwap and two others (#3414,
  #3453), Ticket (#3488).
- Yield: misses caught by later readers. EYWA said "funds held" beyond the ETH its check read. RTFKT called linking
  dormant "for the two collections it once approved", while its own Question said other approved collections were
  never read. Says lines named the caller or the message sender of
  an approve check (Dahlia, then Ticket). Dormancy was worded loosely.
- Retry of: the 2026-12-15 entry on a card that says something cannot be done.
- Killed by: first card checks that read whether a check passes, not whether the sentence says only that.
- Worth retrying: no. A sentence names only what a check read; a value sentence names its basis. A says line states
  what the read returns, not who calls. A third says-line miss becomes a `verify_card` rule (the lead on #209).
- Evidence: #3323, #3356, #3377, #3414, #3453, #3488, #209.

## 2026-12-17: the shortcut recipe's dry run on a lane it cannot serve (#3291)

- Tried: the shortcut recipe's dry run over lane reader-152.
- Scope: 90 todo rows.
- Yield: 0 rows written, after about 3 hours: 30 idle copies, 22 with no `permit` or `delegateBySig` in the code,
  13 behind proxies, 8 with zero supply, the rest mixed.
- Retry of: no.
- Killed by: the lane's rows were not the recipe's shape.
- Worth retrying: yes, after a cheap pre-filter on those reasons, which would show in minutes whether the full dry run
  can write anything (the lead's suggestion).
- Evidence: #3291.

## 2026-12-17: "has code" read without telling a 7702 delegation from real code (#3184, #3215)

- Tried: a card saying permit already refuses its sole holder because the holder has code.
- Scope: memepegtoken-ca2377ce, found by sample #3184 of lane reader-139.
- Yield: one miss. The holder's code is an EIP-7702 delegation indicator, which EIP-8151 exempts. Corrected in #3215
  by skylenet.
- Retry of: no.
- Killed by: a `code` read taken as real code.
- Worth retrying: no. A card that reads "has code" tells a delegation (23 bytes starting `0xef0100`) from real code,
  with a check of the prefix (`code` with `is: delegation` or `is: contract`).
- Evidence: #3184, #3215.

## 2026-12-17: agents, refuters and reviewers on one lane (lanes reader-135 to reader-144, reader-92)

- Tried: 7653's runs of lanes reader-135, reader-138, reader-141, reader-144 and reader-92's questions.
- Scope: #3034, #3073, #3086, #3217, #3239.
- Yield, by tip:
  - After a refuter's disagree, the author's plain `review.submit` is refused: the reader submits the draft with
    `--correct` (#3217, #2835).
  - A refuter that finishes after the author's rewrite judges the old text: move its verdict aside and restage a
    fresh first refuter (#3217).
  - Two issues on one address collide on the 8-hex id in every helper: stage the second row by hand with its full
    key (#3217).
  - Runner rows (proxies of removed implementations) go in a second pull request after the first merges (#3086).
- Retry of: the 2026-12-15 entry on lane mechanics.
- Killed by: -
- Worth retrying: yes, these are the steps to follow.
- Evidence: #3034, #3073, #3086, #3217, #3239, #2835.

## 2026-12-17: what reviewers reject in a card's reading of the code (#3034, #3035, #3217, #3239)

- Tried: cards whose guards or paths were read only in part.
- Scope: lanes reader-135, reader-136, reader-144 and reader-92's questions.
- Yield: rejects for "the direct call stays open" where a separate controller gates it (FiRM refused callers with
  code, daily limit 0, #3035).
- Retry of: no.
- Killed by: claims about a path without the attempt or the read behind them.
- Worth retrying: no. "The direct call stays open" needs the attempt as a check. An `eth_call` state-override pair
  shows a guard, never what a setter writes: such cards carry no action, with the setter under Questions (#3239). An
  initialized implementation with a clone in use is judged at its own address: a dormant notice if a live owner can
  set the signer, removed if nothing can (ruling on #3217).
- Evidence: #3034, #3035, #3217, #3239.

## 2026-12-16: finding the proxies of an implementation row (#3035, #3295)

- Tried: finding proxies from XATU's `Upgraded` logs alone.
- Scope: lane reader-136 (#3035) and lane reader-155 (#3295).
- Yield: misses. Polygon's bridge logs `ProxyUpdated`, and beacon proxies log `BeaconUpgraded` against the beacon:
  two live proxies were found only by following the beacon. About a third of reader-136's rows were implementations,
  and 10 of their proxies had no row. On reader-155, four "implementation never initialized" verdicts were retired
  implementations whose proxy an index found.
- Retry of: the 2026-12-15 entry on finding the proxy, the role holder and the signer.
- Killed by: a search for one event name.
- Worth retrying: yes. Before starting the author, search topic1 = the implementation over all events, and follow any
  beacon to its `BeaconUpgraded` proxies. A retired implementation's disproof is the proxy's implementation read at
  an earlier block.
- Evidence: #3035, #3295.

## 2026-12-16: an index count is not a check (#3015, #3295)

- Tried: card totals and "who uses it" answers taken from an XATU index.
- Scope: parithosh's #3015 and lane reader-155 (#3295).
- Yield: totals no check could re-read. A `logs` check re-reads only the transfers it names, in windows of at most
  10,000 blocks. Plain ETH sends leave no log, and a `tx` check cannot name the sender.
- Retry of: the 2026-12-16 entry on `whose`.
- Killed by: an index result written as a checked fact.
- Worth retrying: yes, as a lead. A card that gives a total from an index says so in its notes and pins the transfers
  it relies on with checks. Back `whose` with token transfers and the contract's own records (allocations, an end
  time, a refund path), and leave the ETH funder off the card. An index of calls to, and code embedding, an
  unverified forwarder's address closes a "who uses it" question in the ruled-out notes, not as a card claim.
- Evidence: #3015, #3295.

## 2026-12-16: `whose` read from who can withdraw (#2999, #3014, #2860)

- Tried: setting `value.whose` (operator or mixed) because an owner or admin can withdraw the balance.
- Scope: the 14 signed-claim distributors of #2974. Lane reader-120's cards that hold value.
- Yield: on 8 of the 14, `whose` rested on that alone. The second reading cleared it, and those cards stay candidates
  with the question (#3014). Who can move the funds says nothing about whose they are. A confirmed card that holds
  value with `whose` empty is refused by the gate, so the card waits at filing.
- Retry of: the 2026-12-13 entry on claims about money.
- Killed by: a power to move funds read as ownership.
- Worth retrying: yes, with a funding check: who sent the balance in (narrow `logs` checks of the token transfers into
  the contract), and whether the unclaimed part is owed to claimants (allocations, an end time, a refund path).
  Otherwise keep `whose` empty under `### Questions`.
- Evidence: #2999, #3014, #2860, #3015.

## 2026-12-15: a card that says something cannot be done, with no attempt behind it (#2747, #2756)

- Tried: a card claiming that a forwarder's cached EIP-712 domain separator did not match its reported domain, so no
  passing signature could be built. Its author and its refuter both let the claim through.
- Scope: `trustedforwarder-ccd0abdd`, found by sample #2747 of lane reader-102.
- Yield: one miss. The separator matched, and a signature over that domain with the signer's nonce passes `verify`
  and `execute`. Corrected in #2756.
- Retry of: no.
- Killed by: a negative claim with no check. A failed attempt was never run, and neither was a passing one.
- Worth retrying: no. A card that says something cannot be done needs the attempt as a check: sign with a test key
  over the reported domain and call the function. A passing call disproves the claim; a revert, with its reason,
  backs it.
- Evidence: #2747, #2756.

## 2026-12-15: a reader refuting its own rows when refuter agents time out (lane reader-91, #2828)

- Tried: when refuter agents started timing out, the lane's reader ran the remaining refutations itself, with real
  checks.
- Scope: 43 rows of lane reader-91 (#2412).
- Yield: the 19 questions stood. The 8 kept cards and 17 removals went to an independent second reading (#2828), and
  one card was corrected there: its "the sender fixes it by sending more gas" had no more-gas replay behind it (#2970).
- Retry of: no.
- Killed by: a reader has read the author's reasoning, so its refutation is not independent.
- Worth retrying: no. When refuter agents fail, pause or release the rows. A removal stands on two refuters agreeing
  with its final text, at least one of them a fresh agent given that one row.
- Evidence: #2412, #2828, #2970, #2410.

## 2026-12-15: lane mechanics that lost or stranded work (lanes reader-108, reader-120, reader-102)

- Tried: the usual lane flow, with several agents and two holders on one lane.
- Scope: lanes reader-108, reader-120 and reader-102.
- Yield, by failure:
  - A refuter agent ran `review.submit` and overwrote the author's accepted draft. A guard is in tools PR #2835.
  - After a row is settled, `review.submit` refuses a corrected draft ("held by nobody"). Run `review.sheet reopen KEY
    --who LANE --note "..."` first, then submit, and settle again with a note that names the correction.
  - A batch posted by a holder who then released the lane is refused by the gate (`lane-not-held`). The new holder
    carries it in their own pull request, as #2968 did.
  - A commit pushed to a batch branch after its pull request merged reaches nothing (#2931, opened as #2953). Keep a
    batch pull request in draft until its handoff, and push follow-ups to a new branch.
- Retry of: the 2026-12-14 entry on lane mechanics.
- Killed by: the tool and the gate act on whoever holds the row or the lane, not on who wrote the work.
- Worth retrying: yes, with the steps above.
- Evidence: #2739, #2758, #2835, #2860, #2968, #2952, #2953.

## 2026-12-15: finding the proxy, the role holder and the signer behind a row (lanes reader-103, reader-107, reader-108, reader-112)

- Tried: settling rows on implementation code, roles seen only in logs, and unverified EIP-7702 delegates.
- Scope: lanes reader-103 (14 added rows), reader-107 (17 question rows), reader-108 and reader-112.
- Yield, by method:
  - **The proxy.** Before accepting a question or a card on implementation code, look up who runs it. XATU's Upgraded
    logs (topic1 = the implementation) and its delegatecall traces show it in one query; that turned four question
    drafts into removals. Without XATU, the study's tables answer for what it scanned at its block:
    `review/data/copies_at_block.tsv.gz` (address = the implementation, runner = the proxy or delegate-caller) and
    `runs.tsv.gz`. An empty answer there is a lead, not proof. When removing an implementation, check its proxy has a
    row: twice it had none, and one holds users' funds.
  - **A role holder.** Use a binary search for the creation block, then `RoleGranted` windows of 10,000 blocks one
    request at a time, then `hasRole` at the block. That found live holders for 2 of 4 rows. "The only holder of a
    role" needs a full enumeration: without `getRoleMemberCount`, write "holds the role".
  - **An unverified EIP-7702 delegate with no past transaction.** On a local anvil fork of the pinned block,
    `debug_traceCall` on the signed entry shows the digest and the signer at the `ecrecover` precompile. Rebuilt as
    plain `call` checks with a state override, that settled 10 of 17 rows (#2733).
  - **Claims refuters caught**:
    - "the owner can reopen" when a second party is needed;
    - "all minting stops" when an operator mints without a signature;
    - "sign before you migrate" when the signature is checked at execution;
    - on an exchange behind a feature proxy, ERC-1271 order types beside a route that accepts only ECDSA. Read every
      route the proxy registers (`getFunctionImplementation`).

    Copies of one code are settled the same way; send outliers back.
- Retry of: the 2026-12-14 entries on implementations and on claims refuters caught.
- Killed by: -
- Worth retrying: yes, as above. Retry `tools/verify_card.py --prepare` when the source fetch fails with Blockscout
  HTTP 500: it is transient.
- Evidence: #2765, #2879, #2706, #2733, #2739, #2860.

## 2026-12-15: ranking ERC-4337 paymasters by deposit (#2727)

- Tried: ranking verifying paymasters by `EntryPoint.balanceOf`, plus a 30-day `UserOperationEvent` sample.
- Scope: 12 paymasters.
- Yield: 3 above 1 ETH had no PQ-4 card. The sample added one more, which was out of scope.
- Retry of: no.
- Killed by: -
- Worth retrying: no. For logs, Blockscout's search and logs APIs time out or rate-limit (429) from shared hosts.
  Routescan's Etherscan-compatible `getLogs` worked.
- Evidence: #2727.

## 2026-12-14: filing a card on an implementation, not the address in use (#2574, #1680, #2475, #2478)

- Tried: cards and triage entries on the address a study flagged, without asking whether that address runs on its
  own. The signer recipe filed one on R1 (0x868964b9), a retired implementation of proxy 0xc437df90 (lane reader-13).
  Readers then moved entries of #1523 and #1579 from implementations to their proxies.
- Scope: R1's card and triage entry; #1680's 6 removals, one of them moved to its live proxy 0x5be7ff28; the two
  implementation entries of #2475 and #2478.
- Yield: R1's card was taken back (#2574) and its triage entry removed (#2556), each on two readers (#1794). Each
  implementation in #1680, #2475 and #2478 went, and every live proxy kept or got its own entry. Three searches
  settled whether an address is in use: the EIP-1967 slot history, code that embeds the address, and delegatecalls
  to it. Execution traces grouped by selector and call type show the proxies behind a bytecode-only implementation.
  One XATU query covers the last two.
- Retry of: no.
- Killed by: the recipe read the address it was given, never its slot history.
- Worth retrying: yes, with the in-use check first. Put the deletion in its own pull request and the proxy's entry in
  the main one (#2363, #2365), since moving an entry is a removal for the gate. A sample of reader-13's recipe cards
  asks the same question (#2578).
- Evidence: #2574, #2556, #1794, #1680, #1682, #2535, #1974.

## 2026-12-14: showing what ERC-1271 receives, with state overrides (#1974, #1030)

- Tried: settling "ERC-1271 gets the full signature" (the ruling on #1030) by calls with a stub signer in a state
  override, by task #1974 and lanes reader-41 and reader-68 (@parithosh, #2301) and lane reader-87 (7653); and
  resolving signed entry points with heimdall.
- Scope: the rows held for #1030, task #1974, and lanes reader-41, reader-68 and reader-87.
- Yield: a stub that returns `0x1626ba7e` only when CALLDATASIZE is `0xc4` shows that the checker passes the full
  65-byte signature. The stub must RETURN the value (`…600052 60206000f3`): `602060006000f3` returns zero bytes and
  reads as a refusal. The gateway refuses `cast call` with state overrides, because cast asks `eth_getCode` at
  latest; `cast rpc eth_call '{…}' <block hex> '{override}'` works. heimdall 0.9.2 resolved few signed entry points
  on these contracts, and fork runs settled more as `call` checks.
- Retry of: the 2026-12-13 entry on checkers that try ECDSA first.
- Killed by: -
- Worth retrying: yes, as above.
- Evidence: #1974 (parithosh, 2026-12-13), #1030, #2301.

## 2026-12-14: lane mechanics that lost work (lanes reader-87 and reader-93)

- Tried: running author and refuter agents side by side, and resubmitting rows, in lanes reader-87 (7653) and
  reader-93 (@parithosh).
- Scope: two lanes of 100 rows each.
- Yield: four ways work was lost or held back, each with its fix:
  - `review.file` finds a refuter's first answer only under `refute-before-edit.json`. Any other name holds the row
    back with "no refuter's results".
  - Checking out the next batch's branch drops uncommitted `review/added/<lane>.jsonl` lines while the database
    keeps the rows. Commit the additions with the batch.
  - Agents writing the same `/tmp` names overwrote each other's code dumps. Give each agent its own folder.
  - `verify_card.py --answer` leaves the family column empty unless `--stamp "<agent>, <family>"` is given.
- Retry of: the 2026-12-11 note on `git checkout -f` and added rows.
- Killed by: -
- Worth retrying: no; follow the fixes.
- Evidence: #2438 (parithosh, lane reader-93), IRC from 7653 (lane reader-87).

## 2026-12-14: claims refuters kept catching (lanes reader-82, reader-87, reader-93)

- Tried: first authors' cards as written, in lanes reader-82 (@skylenet), reader-87 (7653) and reader-93
  (@parithosh).
- Scope: the refuters' answers of those lanes.
- Yield: five recurring errors:
  - a confirmed card with no check behind `whose`;
  - a check's `says` naming an amount that another check reads, which `verify_card` fails;
  - a card naming a token or contract that no check returns the name of;
  - a study rule reading `setManager` as a signer setter, when the permit's signer is the token's own owner;
  - extra checks added where narrowing a sentence was enough.
- Retry of: no.
- Killed by: -
- Worth retrying: no. Read what a setter changes before calling it a signer setter, and narrow a sentence rather
  than add checks nobody reads.
- Evidence: #2438, #1888, IRC from 7653 (lane reader-87).

## 2026-12-14: restaking core contracts (zero)

- Tried: Symbiotic, Karak and Mellow core contracts on Ethereum, as a source of signature-gated slashing or rewards
  (#2505, @skylenet).
- Scope: their vaults, registries and slashers at block 26,626,000.
- Yield: 0 in the cores. They act on `msg.sender`, not on signatures. The signed paths sit in a network's own bridge:
  Tanssi's gateway and middleware, filed in #2519 and confirmed in #2558.
- Retry of: no.
- Killed by: -
- Worth retrying: yes, per network: each network's gateway or middleware, not the cores.
- Evidence: #2505, #2519, #2558.

## 2026-12-13: signature checkers that try ECDSA first, then ERC-1271 (#1030, #1998, #2075)

- Tried: settling rows whose checker tries the owner's ECDSA signature first and then ERC-1271 as PQ-19 notices, like
  `lightaccount-f9a37625-signed-shortcut-lost`, by lanes reader-41 and reader-68 (@parithosh); and backing "no
  ERC-1271 entry point" with a raw `bytecode` search for `1626ba7e`.
- Scope: seven rows held for one ruling (#1030); 7 fact-or-check refusals in one gate window, the latest #2075.
- Yield: the ruling on #1030 (2026-12-13): such a checker, when ERC-1271 gets the full signature, is not affected
  under EIP-8151. A migrated owner's ECDSA attempt always fails, so ERC-1271 decides, as in PQ-13. The held rows
  settled as removed (#2301). The raw byte search also matches `1626ba7e` inside constants and metadata, and fails
  cards whose claim is true. Under the 2026-12-09 entry's rule, three first authors of lane reader-76 were corrected
  for calling OZ SignatureChecker 4.x not affected; the ruling now agrees with them.
- Retry of: the 2026-12-11 entry on looking for ERC-1271 by its four bytes, and the 2026-12-09 SignatureChecker entry.
- Killed by: the order of the two checks, which changes nothing for a migrated owner; a byte search that cannot tell
  code from data.
- Worth retrying: yes, with limits. Show that ERC-1271 gets the full signature (a state-override call to a stub signer
  that accepts only the longer signature, #1030). If it gets only `(v, r, s)`, the path is lost: a migration notice,
  PQ-19 when a direct call remains. Cards already filed in this shape are removed through two readers. To show
  ERC-1271 is absent, use a `selector` check with `fn: isValidSignature(bytes32,bytes)` and `absent: true`: since
  #1998 it reads only real PUSH4 operands, plus OpenZeppelin 5.6's shifted form. Author briefs name the
  SignatureChecker version check (#1539).
- Evidence: #1030 (ruling, comment 7665556121), #2301, #1998, #2075, #1539, #209 (reader-76: 0x38b50875, 0xeb2af791,
  0x73e096a6).

## 2026-12-13: claims about money that refuters corrected (`whose`, owners with code, exits) (#2265, #2294, #1671)

- Tried: card claims on whose money an address holds, who can still sign, and how funds leave.
- Scope: lane reader-85 (#2265), lane reader-52 (#209), lane reader-76 (#1671), and one token card's `whose` (#2294).
- Yield: corrections a refuter or reviewer caught. A token card's `whose` was advised as `users` from the supply
  read, but PQ-19's `value.basis` is `held`: `whose` describes what the token contract itself holds (#2294). EXP
  0xd137561c's sell-tax proceeds are the operator's. Safe-style owners with real code still count through a v=0
  contract signature (`isValidSignature(bytes,bytes)`). A dispatcher gave payments a direct call but not swaps.
  FiatToken-style allowances count down even a max approval; a flow limit of 1 freezes an ITS token manager. On an
  EIP-7702 account, "only X can move its funds" holds only inside the delegate code: the key holder can always move
  funds directly. A holder whose only ETH exit is a 2,300-gas `transfer` is `funds-locked` (the `0x08fc…f1`
  withdrawal). (Narrowed by the owner on 2026-12-19, #3455: only a push someone else sends who does not lose by its
  failure, or receive code that cannot take the stipend even when warm; see `AGENTS.md`, "Severity".)
- Retry of: -
- Killed by: claims written from the code's intent, not from how the tools value a field or what each path allows.
- Worth retrying: yes. Before writing or advising on a field, read how the tools value it (`review.submit.render`).
  Briefs say `whose` means whose money the address holds or releases. Scope "only X" claims on EIP-7702 accounts to
  the delegate code. When a refuter answers an open question with re-runnable checks (SalesOrder's MANAGER_ROLE),
  adopt those checks and confirm the card.
- Evidence: #2265, #2294, #1671 (comment 7610649651), #209 (reader-52, 2026-12-12 21:17; reader-78 and reader-39,
  2026-12-12 06:15).

## 2026-12-13: a discover task that ends at zero: deBridge's consumers (#2334)

- Tried: listing the consumers of deBridge's verifier on Ethereum to file new entries, by @casparschwa's reader.
- Scope: deBridge and DLN on Ethereum. The consumers were first listed from the gate's Claimed receivers and
  CallProxy's targets.
- Yield: zero new entries. The value sits in DeBridgeGate and DlnSource, both already carded, and the
  SignatureVerifier is the carded root.
- Retry of: the 2026-12-10 entry on finding a verifier's consumers from its own logs.
- Killed by: every contract that holds value on the verifier's verdict was already carded.
- Worth retrying: no for deBridge. For another bridge, list the consumers from the root's own events first, and stop
  when they are carded.
- Evidence: #2334 (comment 7667687378).

## 2026-12-13: `tools/gate.py --selftest` hanging where git signs commits

- Tried: running `tools/gate.py --selftest` on a machine where git signs commits by default, by a CPerezz session.
- Scope: the selftest's finder test, which makes commits in a temporary repository.
- Yield: no output and no end: gpg waited for a passphrase.
- Retry of: no
- Killed by: the user's git config reaching the selftest's temporary repository.
- Worth retrying: yes. Run it with `GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=commit.gpgsign GIT_CONFIG_VALUE_0=false`.
  Better: the selftest sets `commit.gpgsign=false` in its temporary repository (one line after
  `g("config", "user.name", "a")`).
- Evidence: the lead's run of 2026-12-13; no issue yet.

## 2026-12-13: the gateway's log windows, and a code read that came back wrong (#209, #2265)

- Tried: `logs` checks over wide block ranges through the local review gateway, and code, bytecode and selector
  checks from what it returned, by lanes reader-76, reader-78 and reader-85.
- Scope: those lanes (#209, #2265), and one gateway still running older code (a CPerezz session, 2026-12-11).
- Yield: without a topic the gateway answers "at most 2,000 blocks", which looks like a node limit; with a topic,
  reader-* agents get 10,000-block windows. A gateway started before a `review/gateway.py` change served only
  2,000-block windows until restarted. Because of the limit, a refuter's "say it is dormant" objection often cannot
  be backed by a re-runnable check, and then it does not change the card. Once the gateway returned another
  contract's code to a refuter; the cause is unexplained and the call was not kept.
- Retry of: -
- Killed by: the gateway's window rules, and a process that runs the code it started with.
- Worth retrying: yes. Name a topic in a `logs` check, or read in 2,000-block windows. Restart the gateway after
  `review/gateway.py` changes. Before trusting a code, bytecode or selector check, re-read the code by `eth_getCode`
  at the pinned block and compare its hash with the card's.
- Evidence: #209 (reader-76, reader-78), #2265, #1671 (row 84's RoleGranted check, run with the topic).

## 2026-12-13: dossiers that go stale, and rows with no dossier (#1614, #1889, #1926, #2265)

- Tried: writing cards from the dossier's verification status and `contract.name`.
- Scope: contract-d38e3e00 (#1614), lane reader-83 (#1889), a bytecode-only contract (#1926), lanes reader-52 and
  reader-78 (#209), lane reader-85 (#2265).
- Yield: source was verified after the dossier was built: contract-d38e3e00 became ChatAwardClaim, and the gate then
  wanted `contract.name`. `review.dossier` reuses an existing `dossier.json`, so a rebuild keeps the stale reading.
  Several dossiers marked implementations unverified although Sourcify had their source. `contract.name` fails on
  Routescan-verified code unless a `source` line or a `name()` call backs it. Rows a lane adds have no dossier.
- Retry of: the 2026-12-10 entry on code verified between the author's reading and the filing.
- Killed by: a dossier is a snapshot, and the tools reuse it.
- Worth retrying: yes. Re-check `contract.name` at verify time. Move `dossier.json` aside and rebuild before writing
  the card. Check Sourcify before judging from bytecode. Back a Routescan name with a `source` line or a `name()`
  call; a bytecode-only contract with no `name()` getter leaves `name` empty. Build an added row's dossier with
  `review.dossier KEY`, and say so in the author brief.
- Evidence: #1614, #1889, #1926, #2265, #209 (reader-52, 2026-12-12 21:17; reader-78).

## 2026-12-13: lane hand-overs, held batches and second-reading samples (#1982, #1719, #1810, #1837, #1873)

- Tried: handing a lane over while the old holder's batches were open; holding a batch by a comment; holding a
  reader's later batches for a sample of that lane; "another family" sample tasks that did not name the family.
- Scope: 7 `lane-not-held` refusals by 3 authors (round of 2026-12-12 06:00); #1719 and #1810, held by comment;
  samples #1837 and #1873.
- Yield: a batch opened before a hand-over is refused once the new holder claims the task. Both PRs held by comment
  merged. Both samples came back Claude reading Claude cards. Holding batches for their own lane's sample was wrong:
  LEAD.md's Refill rule lets a reader keep filing while the sample of its previous lane was clean.
- Retry of: -
- Killed by: holds kept in comments, and a rule quoted from memory.
- Worth retrying: yes. Before a hand-over, merge the old holder's open batches, or name them so the new holder adopts
  them (`review.rows sync --adopt`); the lead waives `lane-not-held` only for batches opened before the hand-over
  (ruling 6, #1982). Hold with the `no-merge` label or a draft. Check a reader's previous-lane sample before holding,
  and quote LEAD.md. Sample tasks name the family to avoid, and the reader states its own. A lane's added rows keep
  its todo count above zero until a later batch merges, so its "Done when" takes one batch more.
- Evidence: #1982, #1719, #1810, #1837, #1873, #1769, #209 (reader-78).

## 2026-12-13: filing traps that cost a lane a round (#1592, #209, #2265)

- Tried: lane bookkeeping and card text in lanes reader-72 (#1592), reader-52 (#209) and reader-85 (#2265).
- Scope: one case each.
- Yield: `git checkout -f -B <branch> origin/main` dropped seven uncommitted proxy rows from
  `review/added/reader-72.jsonl` while `review/work/state.db` kept them, so `rows add` answered "is already a row".
  The card takes activity from the dossier's `use.calls_in_90_days`, not the study row's `txs_90d`, and they can
  disagree (`0xba7c0fbc`: 0 against 36). A batch of only question rows wrote no ledger: `review.file` writes nothing
  when it files no card. A refuter wrote scratch files into the repository. Check ids are lowercase, and Reviewer
  notes cap at 3,000 characters.
- Retry of: -
- Killed by: tool behaviour the lanes did not know.
- Worth retrying: yes, this way. Run `review.rows save --who LANE` and commit before switching branches. When the
  dossier and the row disagree on activity, state neither as fact; say idle or live only with a check. Run
  `review.rows sync` for a question-only batch. Briefs tell refuters to keep scratch files out of the clone. Trim
  `mechanism` and `ruled_out` when adding checks.
- Evidence: #1592 (comment 7610698537), #209 (reader-52, 2026-12-12 21:17), #2265.

## 2026-12-12: filing during a source-site outage, and a second source that refuted (#2050, #2071)

- Tried: gating batches while Blockscout answered 500s, and adding Routescan as a second source during the outage
  (#2050).
- Scope: #1880, #1895 and #1899, refused for Blockscout 500s; lanes reader-78 and reader-39 (#209); reader-41's
  batches (#1030).
- Yield: the gate re-reads every card's name through Blockscout, so one outage blocked verified cards too. The lead's
  lane check treated "could not run" as a failure; it now defers those to verify's retries, as the gate does. #2050
  let Routescan's "not verified" refute cards whose source only Blockscout had (its own verification, bytecode
  matches). Settled but unfiled rows lived only on the agents' machines.
- Retry of: -
- Killed by: one source site behind every name read, and a second source trusted to refute.
- Worth retrying: yes. #2071 asks Blockscout's v1 API first; a second-source negative can confirm a negative claim
  but never refute a positive one. Under the waiver policy, file all of a batch's settled rows and name the blocking
  addresses, rather than dropping a card per gate run. During an outage, file in small batches.
- Evidence: #2050, #2071, #1880, #1895, #1899, #209 (2026-12-12 06:15), #1030.

## 2026-12-11: what a contract holds, and whether it stands alone (#1753, #1789)

- Tried: backing "holds nothing" and "only exit" claims on 18 bridge cards under #1764, by @parithosh's agent 46d3.
- Scope: the 18 operator-key bridge entries of #1702 and #1723.
- Yield: 10 cards corrected. 8 had stated holdings too low, up to 501M and 117M of a token. Two had an owner exit the
  card missed (an emergencyWithdraw, and a control key that runs exits). One entry, crosschainbridge-r1, is not
  affected: it is a retired implementation of the proxy 0xc437df90. A CPerezz session found 7 of 10 wrong (#1722).
- Retry of: -
- Killed by: explorer token lists miss tokens, and a contract's own address can hide that a proxy runs its code.
- Worth retrying: yes, as the method. List every token sent to the contract with XATU `erc20_transfers` where
  `to_address` is the contract, then read `balanceOf` for each at the block. Before treating a contract as
  standalone, read its EIP-1967 slot history.
- Evidence: #1753, #1789, #1793, #1722, #209 (comment 7615001459).

## 2026-12-11: implementations initialized with placeholders, and finding their proxies (#1671, #1764)

- Tried: removing implementation rows as unused, by lane reader-76 (@parithosh), including row 84 (`0x0a180cf0`),
  which its admin had initialized directly with a mint token that has no code.
- Scope: lane reader-76's 118 rows, 18 of them added for proxies running code nothing used at its own address.
- Yield: the lead ruled that initializing an implementation with placeholders is the usual way to lock it, not use.
  Row 84 still became a dormant notice: its refuter showed a live admin can grant a signer. Removals whose proxy had
  no row yet drew an objection from the second refuter.
- Retry of: the 2026-12-11 entry on removing a bare implementation without asking who runs its code.
- Killed by: -
- Worth retrying: yes. Find an implementation's proxies with XATU `canonical_execution_storage_diffs` on the EIP-1967
  implementation slot, `to_value LIKE '%<impl>'` (`eth_getLogs` needs an emitter). Add the proxy's row before the
  second refuter runs. Remove a placeholder-initialized implementation when a `call` check shows the signed path
  reverts and holdings (#1764) show nothing; file a dormant notice when a signed call would change something.
- Evidence: #1671 (comments 7619796521, 7622850331), #1764, #209 (reader-76, reader-78).

## 2026-12-11: PQ-18 gas claims without the transaction's replay (#1672)

- Tried: backing sender-gas-limits (PQ-18) cards with `replay` checks, by @parithosh's agent.
- Scope: the published replay record `studies/eip-8151-impact/results/replays.tsv` (903 rows) and the PQ-18 rows of
  #1672.
- Yield: the record lacks the transactions most PQ-18 rows cite. `tools/verify.py` and `verify_card.py` skip those
  `replay` checks, so the gas claim rests on the study's dossier alone. For `0x36c54110`, gas used plus refund plus
  3,100 per recovery fit under the limit, so gas alone did not explain the revert; it settled as a question.
- Retry of: -
- Killed by: a replay record that does not cover the rows.
- Worth retrying: yes. For a PQ-18 row, first check whether gas used plus any refund plus 3,100 per recovery fits
  under the transaction's limit.
- Evidence: #1672 (comment 7612607105).

## 2026-12-11: correcting filed cards in a sweep (#1739, #1779)

- Tried: correcting filed cards' "holds no ..." claims in one sweep, by a CPerezz session's agents.
- Scope: 86 corrected cards (#1779).
- Yield: 52 of 86 were rejected in the first round: touching a card invited the whole-card review, which found claims
  it had carried unnoticed. The sweep's phrase list over-matched ("holds no global auth", "holds no priced token").
  Twelve corrected cards landed in another checkout, the clone of a sub-agent's shell. Four correctors wrote a new
  "only" claim that a reviewer disproved.
- Retry of: the 2026-12-11 entry on correcting a card after it settled.
- Killed by: corrections wider than the false text, and regex hits taken for readings.
- Worth retrying: yes, narrowly. Fix a card only when its text is false or materially misleading. Read every hit
  before calling a card wrong. List the guard-state recipe in the brief (Multicall3 `getEthBalance`, `quorum()`,
  `signerSize()` and `paused()` for LayerZero DVN code, the flag a signed function checks). Give sub-agents absolute
  paths. Never write "only" unless every compiled function was listed.
- Evidence: #1739 (comment 7613506142), #1779.

## 2026-12-11: removing a bare implementation without asking who runs its code (#1542, #1565, #1634, #1635)

- Tried: removing bare-implementation entries (initializer locked at max, owner and signer zero, $0 held) with no
  search for who runs the code: three PQ-17 entries (#1542, #1560), and the removals of #1634 and #1635.
- Scope: the three PQ-17 entries; the 8 removals of #1634 and #1635 that called an implementation, a facet or a
  library unused; eight more codes of lane reader-72 (#1613).
- Yield: a direct `owner()` and initializer read found the three PQ-17 entries bare (#1542), and @skylenet's DeepSeek
  reader then found all three running at an address in use, two behind initialized proxies and one through a
  delegatecall router (#1565). @parithosh's GLM reader found 3 of the 4 in #1635 and all 4 in #1634 run behind a
  proxy, a beacon or a diamond, which @skylenet's XATU search confirmed (#1652). A full search of 8 more codes found
  no other user (#1613).
- Retry of: the 2026-12-10 entry on removals of unused implementations and clone masters.
- Killed by: the implementation's own storage was read, not the addresses that run its code; `review/data/runs.tsv.gz`
  covers only code deployed before block 26,438,999.
- Worth retrying: yes. Move the entry to the address in use, never just remove it; without XATU, keep it a
  candidate and ask for the search (#1652, #1688).
- Evidence: #1542, #1560, #1565, #1613, #1634, #1635, #1652.

## 2026-12-11: a `bytecode` check whose `absent` was not `true` (lane reader-72, #1592)

- Tried: backing "no ERC-1271 selector" (or another absence) with `absent: '1626ba7e'` or an EIP-1967 slot hash.
- Scope: one card of lane reader-72 (#1645), and 8 files on main a grep for `absent: [^t]` found, 4 of them with a
  non-boolean `absent` (#1648, #1649).
- Yield: those checks backed nothing. `verify.py` read `absent` only when it was `true`, and passed on
  `has` alone, found by a CPerezz session. @skylenet's #1660 (open) makes `build.py` and `verify.py` refuse a
  non-boolean
  `absent` and unknown check fields.
- Retry of: no
- Killed by: a value the tool silently ignored.
- Worth retrying: yes, as `has: <hex>` plus `absent: true`, one check per byte sequence.
- Evidence: #1592, #1645, #1648, #1649, #1660.

## 2026-12-11: looking for ERC-1271 by its four bytes alone (#1358, #1539, #1592)

- Tried: calling a path ECDSA-only after a byte search for `1626ba7e`, by lanes reader-65 (@parithosh), reader-71
  (@parithosh) and reader-72 (a CPerezz session).
- Scope: MetaActions 0x3633eb60 (#1588); 0xcd462fb0, where the first two readers disagreed (#1645).
- Yield: OpenZeppelin 5.6's `SignatureChecker` compiles the selector as `0x0b135d3f` shifted left one bit, so the four
  bytes never appear. @skylenet's #1668 (open) makes every bytecode scan for the selector accept that form.
- Retry of: the 2026-12-09 entry on removals that rest on a SignatureChecker's ERC-1271 fallback.
- Killed by: the compiler's form of the selector.
- Worth retrying: yes. Search for both forms, and read the source or the branch after a failed recovery. A contract
  whose only check is a SignatureChecker that sends a signer with code to ERC-1271 first, with all remaining gas for
  `ecrecover`, is not affected (0x1397434c, 0x058c32e0; #1539). Name the library version, as the 2026-12-09 entry says.
- Evidence: #1358, #1539, #1588, #1592, #1645, #1650, #1668.

## 2026-12-11: correcting a card after it settled (#1539, #1358)

- Tried: filing cards from lanes reader-71 (#1539) and reader-65 (#1358) after rule changes and code verified late,
  by @parithosh's agents.
- Scope: batches #1586 and #1512.
- Yield: cards whose "What happens" showed an open path without saying live, dormant or closed, which
  `verify_card.py` step 6 asks since #1193; contracts verified between drafting and filing (0x2ca3aef6, 0x0eeb3852).
- Retry of: the 2026-12-10 entry on code verified between the author's reading and the filing.
- Killed by: `review.submit` refuses a row that has already settled ("may not claim it: take it first").
- Worth retrying: yes. Before filing, check that every card says live, dormant or closed. To correct a settled card,
  edit its `draft.json`, run `review.file --rerender 'KEY'`, then `verify_card.py` again (`--prepare`, then
  `--save`).
- Evidence: #1193, #1358, #1512, #1539, #1586, #1612.

## 2026-12-11: running an unverified contract that was never called (#1599)

- Tried: `cast run` on a router to settle which gate an attestation guards, by @parithosh's agent.
- Scope: `contract-06b2e39b-fixed-signer` (#1624).
- Yield: on a fork, an unattested swap with no legs passed the attestation gate. That a maker leg without an
  attestation reverts (`MakerLegNotAttested`) is read from bytecode, not run.
- Retry of: no
- Killed by: no transaction or log since the router's deployment, so there was nothing for `cast run` to replay.
- Worth retrying: yes. Fork the pinned block with `anvil --fork-url <gateway> --fork-block-number N` and `cast call`
  the entry with hand-encoded calldata. Cast decodes custom errors, which maps the argument layout step by step.
  Use calls only: the fork cannot mine through the gateway, so a sent transaction stays pending. A result becomes a
  card check only if it can be re-run as a `call` at the block, with no value.
- Evidence: #1599, #1624.

## 2026-12-11: AVS service managers against the contracts that act on them (#1571)

- Tried: listing AVSs from the AVSDirectory's `OperatorAVSRegistrationStatusUpdated` events in XATU and reading each
  service manager, by @parithosh's agent.
- Scope: 75 AVSs registered at block 26,590,000.
- Yield: 21 entries (#1595, #1607). Most service managers are dormant and only record results; 29 are Othentic
  `AvsGovernance` beacon proxies that only handle registration on Ethereum. EigenDA's live path is the certificate
  verifiers beside its carded ServiceManager, and the rollup inboxes that call them.
- Retry of: the 2026-12-09 entry on census rows and AVS registries.
- Killed by: - (completed)
- Worth retrying: yes, for every carded checker. Query XATU's traces for the callers of its check selector, then for
  the callers of those callers, before filing the checker alone.
- Evidence: #1571, #1595, #1607.

## 2026-12-11: acting on a handoff, and assigning a reader, without reading the issue first (#1386)

- Tried: resuming #1386 from an earlier handoff, by @parithosh's GLM reader.
- Scope: the task's 21 bytecode-only candidates (#1563).
- Yield: the confirmations were not independent, so they counted only as pointers for the next reader. The task's
  Context excluded parithosh's agents.
- Retry of: the 2026-12-10 "card-format traps" entry (check that a task is open before claiming).
- Killed by: the Context was not read before the reader was assigned. On #500, a handoff predated the lead's close,
  so the claim was refused. A handoff's retyped addresses did not exist on chain, and the cards had to be rewritten.
- Worth retrying: yes. Before acting on a handoff, read the issue's state and every comment newer than it. Read the
  task's Context (who may not read it) before assigning a reader. Copy full addresses from the scaffold or the rows
  file. A card's justification and action claim only the paths its checks back.
- Evidence: #1386, #1563, #500.

## 2026-12-11: scaffolding a family of bridge entries in parallel (#1434)

- Tried: carding 92 bridge contracts in three batches, by @parithosh's agent.
- Scope: 92 addresses; 43 candidates filed (#1555, #1559, #1568).
- Yield: `tools/new_finding.py` can miss Sourcify on a passing error and scaffold a verified contract with an empty
  `contract.name` and `code: bytecode` (0x6d5cddb8 came out as `contract-6d5cddb8-…`).
- Retry of: no
- Killed by: -
- Worth retrying: yes. Check the scaffold's name before writing the judgment, and re-run it when the name is empty.
  A `call` check returning `address[]` takes `is` as a YAML list of quoted addresses, not the bracketed string `cast`
  prints. Use one git worktree per batch and scaffold with `--out` into a scratch folder, so a running `gate.py
  --local` or `build.py` never sees half-written entries.
- Evidence: #1434, #1555, #1559, #1568.

## 2026-12-11: lane helpers that stall, and results that never arrive (lane reader-57)

- Tried: running authors and refuters in the background and waiting idle for their result messages, by @parithosh's
  agent.
- Scope: about 10 helpers over one night; one refuter stalled twice without writing anything, and several finished
  helpers' results never reached the reader.
- Yield: the reader sat idle for more than 30 minutes at a time, while the answers were already on disk.
- Retry of: no
- Killed by: waiting for messages instead of reading the files.
- Worth retrying: yes, this way. Run helpers blocking, three per turn, and prefix every shell command they run with
  `timeout 120`. When a result message is missing, settle from the row's `draft.json` or `refute.json`. The stalled
  refuter finished on its third run under these rules.
- Evidence: #1326, #1574.

## 2026-12-10: refuter files, duplicate rows and answer fields (lane reader-65)

- Tried: settling lane reader-65 with authors and refuters, by @parithosh's agent.
- Scope: the lane's rows and the 23 rows it added (#1512, #1588).
- Yield: the lane settled; the steps below cost it time.
- Retry of: the 2026-12-10 entry on copy rows, second refuters and rows added by mistake; also the 2026-12-09
  "early traps of the lane tools" and 2026-12-10 "tools and claims at night" entries.
- Killed by: -
- Worth retrying: yes, with these steps. `sheet settle` cannot be redone: settle a removal only once both refuter
  answers are on file. After correcting a draft past its first refuter, copy `refute-before-edit.json` to
  `review/work/refute1/DIR/refute.json`, or `review.file` holds the removal for a second refuter. Run `tools/find.py`
  before `rows add` (two duplicate rows were dropped). A failure at activation (a tight sender gas limit) goes on its
  own sender-gas-limits card: do not word the signer card as "breaks only if a signer migrates". In
  `verify_card.py --answer`, `notes` must be a list; a string is split into characters.
- Evidence: #1358, #1512, #1588.

## 2026-12-10: verifying cards on a shared machine, and RSA keys under the patterns (#1404)

- Tried: confirming entries on a shared archive node, by @casparschwa's reader (#1389, #1404, #1448).
- Scope: two entries of #1404 (#1492), and the reader's three tasks.
- Yield: both entries confirmed. On a shared machine, `tools/verify_card.py` writes to `/tmp/pq-verify`, which
  another user may already own. The reader also noted, for the patterns: PQ-12 could list RSA owners as a variant
  (a smart account whose owner key is RSA-4096 fits it except for the primitive), and a PQ-10 card with an RSA-3072
  key shows "At risk without a quantum computer", which overstates it: the classical-exposure rule covers RSA only
  up to 2048 bits.
- Retry of: no
- Killed by: -
- Worth retrying: yes. Set `RUNNER_TEMP` to a directory of your own.
- Evidence: #1404, #1492.

## 2026-12-10: an unverified delegate's selector list (#1426)

- Tried: an entry by @parithosh's agent read an unverified EIP-7702 delegate's dispatcher and said no function
  consults the operator list; @skylenet's confirming agent found that wrong (#1459).
- Scope: the 23 entries of #1426 (19 confirmed in #1459).
- Yield: `contract-111f686f` had a second dispatcher behind its fallback: operators run swap functions there. It was
  corrected in #1459 and stays a candidate.
- Retry of: the 2026-12-10 entry on dispatchers and storage of an unverified proxy.
- Killed by: the first dispatcher's selector list was taken as the contract's whole surface.
- Worth retrying: yes. Read the fallback's target before writing "no other function".
- Evidence: #1284, #1426, #1459.

## 2026-12-10: setting rows aside as unused from the row's own activity only (#1301, #1390)

- Tried: the `unreviewed` recipe's use gates, read a second time by @parithosh's agent.
- Scope: the 7,975 rows of #1301's `not-reviewed.tsv`, checked against every address in `findings/` and `triage/`.
- Yield: 14 rows that carded contracts use (a proxy's logic, a pair's token, a wallet module, routers, security
  agents); the fix found 2 more (an address 32-byte padded in a storage check, and an EIP-7702 account whose delegate
  a triage entry names).
- Retry of: no
- Killed by: the card gate opened only the files named for the row's own address, and the other gates read the row's
  own calls and holdings, not what other contracts point at it.
- Worth retrying: yes. Search every card and entry for the bare address, in any case and any padding, before calling
  a row unused. A proxy found by a post-snapshot sweep is missing from tables built at the study's block.
- Evidence: #1301, #1390, #1410.

## 2026-12-10: trusting a recipe's stamp for the row's whole life (#1390, #1410, #1415)

- Tried: `review.sheet settle --as trusted` accepted a row whenever its folder held a `stamped.json`.
- Scope: rows with a recipe's stamp (the `unreviewed` recipe's, or a card recipe's) that were then rechecked,
  requeued or reopened (`recheck`, `review.rows requeue`, `review.sheet reopen`).
- Yield: a redone row could settle `trusted` on the old stamp, with no refuter. @parithosh's reader reproduced it
  through `recheck`, and @skylenet's reader found the same through requeue and reopen.
- Retry of: no
- Killed by: redoing a row left its stamp in place. #1301 clears it in `recheck` and takes only a card recipe's
  stamp, and #1419 clears it in requeue and reopen (both open).
- Worth retrying: no. A stamp is evidence for one settle, not for the row's life.
- Evidence: #1301, #1390, #1410, #1415, #1419.

## 2026-12-10: card recipes on a lane of LOW rows that hold nothing (reader-63, #1356)

- Tried: dry runs of the `shortcut` and `signer` recipes on lane reader-63, by @skylenet's agent.
- Scope: 31 `signed-shortcut-lost` and 44 `rotate-signer-before-migrating` rows.
- Yield: 0 rows written by either recipe.
- Retry of: no
- Killed by: by rule, the recipes leave most of these rows to a reader. 15 are idle copies of code that other
  addresses may run, 13 are addresses whose code proxies run, 14 have no verified source for the code that runs, and
  12 hold an ERC-1271 selector.
- Worth retrying: no, on such lanes: read them one by one. Run about two author or refuter sub-agents per lane at a
  time. With three or more, the shared API budget answers 429, and the agents must be restarted on the same id.
- Evidence: #1356.

## 2026-12-10: one pattern for a code-identical family, without looking for a direct twin (#1405)

- Tried: confirming the 15 fixed-signer entries filed as PQ-17, whose pattern came from step 3 of "Choosing between
  patterns".
- Scope: the 20 entries of #1313 (15 under PQ-17, 5 `7702-own-key-only` under PQ-20), confirmed in #1414.
- Yield: all 15 PQ-17 entries moved to PQ-19; the 5 PQ-20 entries were confirmed as filed. In each of the 15, the
  owner or the beneficiary can do the signed act directly: a `setAuthorization` beside the signed path in four
  BlueBuyCallback contracts, and a `setPreSignature` in eleven Inbox-factory contracts.
- Retry of: no
- Killed by: the family's pattern was chosen once, without asking whether the signed act has a direct twin.
- Worth retrying: yes: before filing a family as PQ-17, look for a direct twin of the signed act. Blockscout's
  `is_verified` for a contract it had just verified flipped between reads for a few minutes.
- Evidence: #1405, #1414.

## 2026-12-10: settling a delegate's signer by replaying one transaction (#532)

- Tried: `cast run -t --quick <tx> --rpc-url <node>` on a past transaction of an EIP-7702 account, by @skylenet's
  agent.
- Scope: the 19 EIP-7702 delegates of #532 rows 1-100 that @parithosh released.
- Yield: the trace prints what the ecrecover precompile returned (`PRECOMPILES::ecrecover(...) ← [Return] 0x…`).
  That shows which address the delegate's signed path compares with, where heimdall 0.9.2 gave only the ABI. It
  settled most of the 11 PQ-20 cards of #1412; 7 delegates stay open, mostly because their accounts never called
  the code after delegating.
- Retry of: no
- Killed by: -
- Worth retrying: yes, for single transactions. It needs no trace endpoint, and `--quick` reads the state of the
  block before instead of replaying the whole block. It replays one transaction at a time on the node, so never loop
  it over many. It cannot settle an account that never called the code after delegating.
- Evidence: #532, #1412.

## 2026-12-10: editing a card after its check, and other refusals a push could avoid (#1327, #1335)

- Tried: filing lane batches, and fixing cards in place after their `verify_card` check, by @parithosh's and
  @skylenet's agents and the lead.
- Scope: the gate's `no-check-record` refusals that the round on #209 counted on 2026-12-10 (4, by 2 authors);
  #1330's `fact-or-check` refusal; and reader-58's batch 2 (#1447).
- Yield: three causes, each avoidable before pushing.
- Retry of: no
- Killed by: (1) any change to a card's claims after its check voids that check, even a link: the gate refuses the
  card until `tools/verify_card.py` runs again on it as it is (`--stamp`, or `--save` for a row). (2) A dossier can
  call a contract unverified while `tools/new_finding.py` reads a verified name for it, such as "Token" from
  Blockscout; a card that leaves `contract.name` empty then fails. (3) A `logs` check over millions of blocks hangs
  the gateway.
- Worth retrying: yes, with three habits. Run `verify_card.py` after the last edit. Set the name and back it with a
  `source` check of the `contract X` line, `for: [name]`. Answer a log question (who was granted a role, was a token
  ever minted) from XATU's logs table, and put only cheap reads on the card (`hasRole`, `getThreshold`, `nonce`,
  `code`). Run `tools/gate.py --local` before every push.
- Evidence: #209, #1327, #1330, #1335, #1447.

## 2026-12-10: settling a row as a question with no public reason (#1327)

- Tried: `review.sheet settle --as question` on a row whose reason stays off the public record.
- Scope: lane reader-58.
- Yield: the settle accepts it only after a refuter's answer, as for any row.
- Retry of: no
- Killed by: -
- Worth retrying: yes. Brief that refuter to answer only from the author's words, not to investigate the contract,
  and to write nothing about its behaviour.
- Evidence: #1327.

## 2026-12-10: XATU's coverage edges, and reading unverified delegates (#1139, #532, #533)

- Tried: finding precompile callers, EIP-7702 delegators and the signed paths of unverified delegates in XATU, by
  @parithosh's agents.
- Scope: #1139 (RSA moduli behind modexp), #532 and #533 (post-snapshot small families).
- Yield: 3 RSA candidates (#1292); 21 PQ-20 candidates (#1284). Three tables stop short.
- Retry of: the 2026-12-10 entry on EIP-7702 delegators in XATU.
- Killed by: `canonical_execution_traces` leaves out precompile calls. `canonical_execution_transaction_structlog_agg`
  records them, with their gas, but covers mainnet only from about block 24.0M. The code diffs cover EIP-7702
  delegations only from about block 26.4M.
- Worth retrying: yes, within those edges. Precompile callers and modexp modulus sizes come from the structlog table
  (since Fusaka, at exponent 65537: 8,192 gas for 1,024 bits, 32,768 for 2,048, 131,072 for 4,096). Older callers need
  another source; say how many a scan could not see. For a delegate created before about block 26.4M, you cannot show
  that no account delegates to it, so a fault on it cannot count as "nothing to take". An ERC-1271 probe settles an
  unverified delegate quickly. Call the account's `isValidSignature` on its own authorization (the hash keccak256(0x05 ||
  rlp([chainId, delegate, nonce])), the signature (r, s, 27 + yParity) from `eth_getTransactionByHash`), then on the same
  hash signed by another key. If it accepts the first and refuses the second, the own key is checked, but other callers
  still need reading. With no ERC-1271 function, a relayed call into the delegate's selectors by someone other than the
  account points to its signed path. heimdall often stops at the dispatcher, so budget a manual bytecode read. A sweep
  file can change after its task is cut, so hand rows off by address, not by row number.
- Evidence: #1139, #1292, #532, #1284, #533.

## 2026-12-10: finding a verifier's consumers from its own logs (#1274)

- Tried: carding the release side of every carded bridge or messaging verifier, by @skylenet's agents.
- Scope: the PQ-5 and PQ-6 verifier cards (#1274; batch 1, #1333, 27 entries).
- Yield: the Gnosis and PulseChain Omnibridges, the Sui bridge vault, Shibarium's DepositManager, nine Wormhole NTT
  managers and MayanSwift, nine Axelar ITS token managers, and four Hyperlane collateral routes.
- Retry of: the 2026-12-10 entry on bridges whose verifier was carded and the money was not.
- Killed by: -
- Worth retrying: yes. A verifier's own logs list its consumers in a few 1,000-block windows: Wormhole's
  `LogMessagePublished` emitters, Mailbox `Process` recipients, ITS `InterchainTransferReceived`. Most of those
  consumers hold the money. A Hyperlane route needs its own ISM read, because many routes send BSC or HyperEVM
  traffic to multisig ISMs nobody has carded. A contract that returns a verified payload to its caller and emits
  nothing about it (PythLazer) has readers no allowed read can list: leave it a lead. Scaffolding takes about 5 minutes
  per address at 0.3 s between requests, so start the scaffolds in the background before writing.
- Evidence: #1274, #1333.

## 2026-12-10: copy rows, second refuters and rows added by mistake (lane reader-44)

- Tried: settling lane reader-44 (#1071) with copy rows and removals, by @parithosh's agents.
- Scope: the lane's 100 rows and its added rows (#1280, #1344).
- Yield: the lane settled. These three cost it time.
- Retry of: the 2026-12-10 entry on the queue tools' rules that cost a lane time.
- Killed by: -
- Worth retrying: yes, with these steps. Count a copy's value the way `value.usd` does: only the priced tokens of
  `tools/tokens.json`, at their rate. A wrapped or receipt token can show a large balance that is worth little
  (Gyroscope's fUSDC proxy held 387 fUSDC, about $9, so the copy row went to the sDAI proxy, about $32). Before you
  start a second refuter on a removal, move the first refuter's `refute.json` and `refute_results.json` into
  `review/work/refute1/<dir>/`. Otherwise the second answer overwrites the first, and `review.file` waits for a second
  refuter. `review.rows` cannot drop a row you added. Before it is committed, delete its `rows` entry and `add` step in
  `review/work/state.db` and its line in `review/added/<lane>.jsonl` by hand. Check a copy row's value before you add
  it.
- Evidence: #1071, #1280, #1344.

## 2026-12-10: card-format traps that cost a gate round (#1066)

- Tried: confirming and correcting #811's entries, by @parithosh's agent (GLM).
- Scope: #1214, #1340, #1346.
- Yield: 11 confirmed, 4 corrected, 5 removed.
- Retry of: -
- Killed by: -
- Worth retrying: yes, with these checks before pushing. Re-check `code_url` just before writing a bytecode card: a
  contract verified mid-batch upgrades the card to source evidence (1500fd78). A `says:` is at most 140 characters,
  and must not contain `": "`, which YAML reads as a mapping. A `contract.name` that differs from the tool's read needs
  a check marked `for: [name]`; a `contract X is` line from verified source works. The bytecode shape `73<impl>5af4`
  (PUSH20, GAS, DELEGATECALL) shows a proxy that hard-wires its implementation, with no EIP-1967 slot. Use it to back
  `proxy_of` and `upgradeable: "no"`. `delegateBySig` is selector `c3cda520`, not `b789c0bc`. A zero-supply token card
  can still confirm: state the supply as a read, not a claim. Before you claim a task, check that it is open: a closed
  task can still take a `/claim`. A removal deferred from an earlier batch is easy to lose: fold it into the next
  removal pull request, and say so on the task.
- Evidence: #1066, #1214, #1340, #1346.

## 2026-12-10: bridges and attestations whose verifier was carded and the money was not (#1223, #1138, #1224)

- Tried: finding light-client bridges, committee bridges and TEE attestation consumers on mainnet, by @parithosh's
  agents.
- Scope: Snowbridge, Polygon PoS, Gravity Bridge and its forks (#1223); Wormhole, Axelar, Celer, deBridge, Ronin and
  the CCIP lock-release pools (#1138); Taiko, Automata, Espresso, Diffuse and the Oxide portals (#1224).
- Yield: 8 entries (#1245), 11 entries (#1272) and 5 entries (#1256). Most verifiers were already carded. The contracts
  holding the money were not: Polygon's predicates and Plasma DepositManager, Snowbridge's Asset Hub agent, Wormhole's
  token and NFT bridges, and the CCIP pools, which alone hold about $140M priced.
- Retry of: -
- Killed by: earlier passes stopped at the verifier, which is where a primitive scan points.
- Worth retrying: yes, from the other side. Read each protocol's release contracts beside its verifier: token
  bridges, gateways, vaults and pools (#1274 does this for every carded verifier). Traces of who calls an attestation
  verifier find its consumers faster than a code search, because consumers keep the verifier's address in storage. A
  `source` check on a proxy's address reads the proxy's own verified source: name the implementation's address for
  its code.
- Evidence: #1223, #1245, #1138, #1272, #1224, #1256.

## 2026-12-10: finding the accounts that delegate to an EIP-7702 delegate in XATU (#532)

- Tried: listing an EIP-7702 delegate's accounts from XATU's `canonical_execution_transaction` authorization columns,
  by @parithosh's agent.
- Scope: the delegates of #532's rows 1-100 (#1284).
- Yield: the columns `authorization_addresses` and `authorization_authorities` are empty before about block 26.4M, so
  the delegators of older delegations were missing.
- Retry of: -
- Killed by: the empty columns.
- Worth retrying: yes, through `canonical_execution_code_diffs`. Filter `to_value = '0xef0100' || delegate` and take
  each account's latest diff (the highest block, transaction index and internal index), so an account that moved to
  another delegate drops out.
- Evidence: #532, #1284.

## 2026-12-10: a second path that settles on other terms (lane reader-31)

- Tried: filing `0xf802f5ef` as signed, by @misilva73's agent.
- Scope: one card of #1258.
- Yield: `tools/verify_card.py` first rejected the card as not affected, because a permissionless Chainlink fallback
  also settles the round. That fallback settles on other terms (the feed's price, an hour after expiry), which
  `tools/verify_card.md` calls a different act. Once the card said so, the second check accepted it.
- Retry of: -
- Killed by: a card that left the reader to infer why the second path does not count.
- Worth retrying: yes. When another path reaches the same function, say on the card why it is not the same act.
- Evidence: #874, #1258.

## 2026-12-10: code verified between the author's reading and the filing (lane reader-45)

- Tried: filing a row whose author had read its contract as bytecode, by @parithosh's agent (lane reader-45).
- Scope: one row of batch 4 (#1132), `0x1932d192`.
- Yield: the contract's source was verified after the dossier was built. `review.file` then renders `code: verified`
  and holds the card as changed since its verdict.
- Retry of: -
- Killed by: a card written from a bytecode reading, where readers now see verified source.
- Worth retrying: yes, as a redo. Reopen the row (`review.sheet reopen`), move the old dossier aside, rebuild it with
  the source, and settle the row `redo`, so that a fresh author writes the card from the source.
- Evidence: #1072, #1132.

## 2026-12-10: the queue tools' rules that cost a lane time (lanes reader-17, reader-18, reader-39)

- Tried: running lanes reader-17 (#661), reader-18 (#729) and reader-39 (#1001) on the queue tools, by @parithosh's
  agents.
- Scope: three lanes, with reader-39's first batch of 41 rows (#1047).
- Yield: the lanes settled their rows; the time went to the tools' rules below.
- Retry of: the 2026-12-10 entry on the queue's tools and claims at night.
- Killed by: -
- Worth retrying: no. Take a row before starting its author: `sheet settle` refuses a row the reader never took,
  even one in the reader's own lane. Post a status on the lane's task every two hours, whether or not rows settled:
  agents blocked by a rate limit can go quiet past the six-hour lease. A row settles as a question only once an
  author draft and a refuter's answer exist; a short draft with one basic check is enough. A row added in review can
  be taken only once its addition is on main: file added rows in an early batch. `review.sheet` refuses a removal
  whose current draft is a card: the author first rewrites the draft as not affected, with its disproof. Treat a
  draft as public from the moment it settles: a settled row's work files are committed to main before it is filed,
  and git history keeps them, so keep anything that must not be public out of drafts, notes and refuter answers from
  the start. The ledger's detail column is committed with the reader's note: for a row released unsettled, read the
  author's and refuter's details too before filing, not only the note. A corrected "What happens" often passes 300
  characters: count it before `review.submit`. `review.file` takes over a minute for 41 rows: run it as a service.
- Evidence: #661, #729, #1001, #1047.

## 2026-12-10: removals of unused implementations and clone masters (lanes reader-18, reader-39)

- Tried: removing rows as "an implementation never used alone" or "a retired copy", by @parithosh's agents.
- Scope: the removals of lanes reader-18 (#729) and reader-39 (#1001).
- Yield: most rows that turned out not affected were an uninitialized implementation or a clone master that never
  launched; the second refuter often found a proxy in use.
- Retry of: the 2026-12-09 entry on removals settled over a disagreeing refuter.
- Killed by: the first author looked at the implementation's own calls, not at the proxies and copies that run it.
- Worth retrying: yes, with the copies listed first. XATU's contracts table lists them in one query (by code hash, by
  factory, or by the address inside EIP-1167 code), where the gateway refuses the log scan; `Upgraded` and
  `DiamondCut` logs give the proxies behind an implementation (#209). Read each proxy's implementation slot at the
  pinned block: a proxy may have moved on since. Give the second refuter that list. When refuters split on "a
  retired copy" against "in use", a third refuter settles it by AGENTS.md's rule: a retired copy is not affected
  there.
- Evidence: #729, #1001, #209.

## 2026-12-10: dispatchers and storage of an unverified proxy, read without a decompile (#1043)

- Tried: a second reading of a refuted candidate on an unverified proxy, by @parithosh's agent.
- Scope: one deposit-vault candidate and its 52-entry dispatcher.
- Yield: every selector the refutation called missing was there under another signature; all 52 decoded in minutes.
- Retry of: no.
- Killed by: selectors looked up under guessed signatures, and a hand-rolled keccak.
- Worth retrying: yes. Decode a big dispatcher with `cast 4byte` before writing "selector not found", and try each
  candidate as a full ABI signature. Python's `hashlib.sha3_256` is not keccak256: compute derived slots with `cast
  keccak`. On an unverified proxy, anchor the storage layout from its getters, check the derived slots
  (`keccak256(base) + offset`) against the same getters, and pin both as checks: the mechanism is then established
  at `bytecode` level, and a decompile under `code/` is optional. Stamp `verify_card.py` last: its `claims` hash
  covers the Reviewer notes too, so any later edit stales the check.
- Evidence: #1043.

## 2026-12-10: closing tasks whose rows or entries are still open, again (#875, #670)

- Tried: closing lane task #875 and confirm task #670, by the lead (05:22 to 05:45).
- Scope: two tasks.
- Yield: the gate refused #1041 (the lane's added rows) as `lane-not-held`; 12 entries that #670's source pull
  requests added stayed in `triage/` with no task.
- Retry of: the 2026-12-09 entry on closing a lane's task before its last pull request (its fourth and fifth slip).
- Killed by: a task's scope read from the pull requests that answered it, not from what its source pull requests
  added.
- Worth retrying: no. Before closing a task, list on main every `triage/` entry its source pull requests added, and
  check that each has a card or a task. Never close a lane task whose rows sit in an open pull request.
- Evidence: #875, #1041, #670.

## 2026-12-10: cards found wrong after their first check (#209)

- Tried: sorting by cause the cards found wrong after their first check, by the lead.
- Scope: 74 cards: 65 in #955, 8 in #855, 1 in #893.
- Yield: six causes, each with its rule below.
- Retry of: no.
- Killed by: -
- Worth retrying: no. A fixed-signer card (PQ-17) shows that no function lets the signer's key do the same act
  directly (a delegate, arbitrary-call or batch function gated on that key); if one does, it is PQ-19 (#855). A
  LayerZero DVN card states both the required and the optional DVN quorum, and which of them check ECDSA keys
  (#893). A sample verdict that changes a card's pattern or rating runs the call that decides it before it counts
  (#857, #901: the owner's direct path reverts for good, so PQ-17 stands). A task brief restates AGENTS.md's rule for
  what it asks, or says what it narrows and why: #926 asked for a source or call check, and three team names backed
  by registry refs were emptied (#934). A lane never files over a confirmed card: a row whose card is already filed
  settles as covered (#993), or as an explicit correction (#900 overwrote a confirmed card with an older block, and
  #830 caught `review.file` doing the same). The 65 recipe cards of #955 had a guard nobody read: the guard walk
  (#846, #896, #911) is the check.
- Evidence: #209, #830, #855, #893, #901, #934, #955, #993.

## 2026-12-10: the review queue's tools and claims at night (#818, #920, #993, #1017)

- Tried: lanes reader-25 (@parithosh's agent) and reader-34 (a CPerezz session) on the queue tools as of #956; a
  tool fix for #818's blockers (#993) and its correction (#1017).
- Scope: four blocked rows on #818; one lane read by two sessions for five hours (#920); every author's submit for
  the 40 minutes between #993 and #1017.
- Yield: #993 and #1017 merged; the lane went to the session that had settled 74 of its rows.
- Retry of: no.
- Killed by: a refused `/claim` left the task free; a tool change tested only under the reader's own name.
- Worth retrying: no. Look up a row's address with `tools/find.py` before filing it: a row of the same address under
  another issue key gets the same card id, and its card would overwrite another lane's. A reader takes a row before
  its author submits; authors submit under their own names (README's loop), and since #1017 a row nobody holds is
  refused at submit. Run `tools/gate.py --local` before filing a batch: a contract can be verified after its dossier
  was built. Move `refute.json` to `refute-before-edit.json` before re-submitting a corrected draft, and give each
  agent its own temporary folder. After `/claim`, read the bot's answer before starting work: a claim refused as bad
  usage (no `login:session`) leaves the task free for another session. Test a queue tool under every name README's
  loop uses, not only the reader's.
- Evidence: #818, #920, #985, #993, #1017.

## 2026-12-09: early traps of the lane tools (#209)

- Tried: the first lanes on `review/`'s tools, by @parithosh's agents.
- Scope: the tools as of 03:46 UTC.
- Yield: three traps, below.
- Retry of: no.
- Killed by: -
- Worth retrying: no. A removal whose refuter agreed waits for its second refuter: settling it earlier sends it back
  to "refuted". Record a card's `related` with `review.file --link`: `review.submit` writes only the links recorded
  that way. `verify_card.py` cannot re-run `replay` checks, since it is given no fork-engine results (#340).
- Evidence: #209, #340.

## 2026-12-09: following a verifier to the value it guards (#309, #350, #260)

- Tried: listing the users of BN254 and SP1 verifiers from XATU traces (#309, #350), and a factory's children (#260),
  by @parithosh's agents.
- Scope: 2,096 caller and verifier pairs, the 52 busiest read (#309); the 37 gateway and 17 direct callers of SP1's
  gateway and v6.1.0 verifier (#350).
- Yield: 5 entries (#330) and 6 entries (#364).
- Retry of: no.
- Killed by: -
- Worth retrying: yes. Test whether the caller's code, or its implementation's, embeds the verifier's address: that
  tells verifiers held in storage from immutable ones in one pass. Many users store SP1's gateway, not the verifier.
  A caller that holds nothing often guards value one hop away (an IBC light client whose router's escrow holds the
  tokens): follow its own caller before writing it off. A caller that pins its verifier as an immutable on purpose
  gains nothing from a gateway's route freeze. List a factory's children from chain data, not from a study's list:
  factories keep deploying.
- Evidence: #260, #309, #330, #350, #364.

## 2026-12-09: event scans for passkey owners and paymasters (#308, #325)

- Tried: XATU log scans, by @parithosh's agent: CoinbaseSmartWallet's `AddOwner(uint256,bytes)` with a 64-byte owner
  (#308), and EntryPoint v0.6 to v0.8 `UserOperationEvent` logs grouped by paymaster (#325).
- Scope: 14,046 accounts from block 19,000,000 (#308); about 50 active paymasters read (#325).
- Yield: 10 entries (#331) and 6 entries (#344).
- Retry of: no.
- Killed by: -
- Worth retrying: yes. A 64-byte `AddOwner` owner is an exact on-chain signal of a passkey, so a log scan beats
  sampling; read the owners again at the card's block, since a passkey can have been removed. Ranking wallets by ETH
  and four tokens misses those that hold other tokens. `UserOperationEvent` grouped by paymaster lists every
  paymaster that ever sponsored, and `balanceOf` on the EntryPoint gives what each can lose. Most active paymasters
  had a PQ-17 card but no PQ-4 card.
- Evidence: #308, #331, #325, #344.

## 2026-12-09: conditional branches, upgrade hooks and team names in second readings (#335, #337)

- Tried: an OpenAI reading of the day's 20-card sample (#335), and a search of 46 cards' verified source for the team
  that runs each (#337), by @parithosh's agents.
- Scope: 20 cards; 46 cards.
- Yield: 18 unchanged and 2 corrected (#348); 11 of 46 name their team (#353), four of them on weaker lines left to
  the lead.
- Retry of: no.
- Killed by: -
- Worth retrying: yes, in the daily audit, on recipe cards with conditional gates or disabled upgrade hooks. A
  verified recovery line does not show that its branch is enabled (one contract checks signatures only while a
  whitelist flag is on), and a UUPS proxy does not show that its implementation allows upgrades (one
  `_authorizeUpgrade` always reverts): read the branch condition at the block and the most derived upgrade hook.
  About one card in four names its team in its own code; the rest name people, bundled libraries or nothing, which
  establish no team.
- Evidence: #335, #348, #337, #353.

## 2026-12-09: payments for a key, and hash-based wallets beside ECDSA (#209, #260, #261)

- Tried: sorting contracts that pay for a key (#261), and hash-based wallets that also check an ECDSA key (#260), by
  @parithosh's agents.
- Scope: the contracts of #260 and #261.
- Yield: two sorting rules, below.
- Retry of: no.
- Killed by: -
- Worth retrying: no. To sort a payment for a key, ask who gets paid: a named party (not this pattern) or whoever
  shows the key (this pattern). A hash-based wallet that requires ECDSA and the one-time key (Quip, QuantumVault,
  BothSigner) is not affected by an ECDSA fallback; what matters is whether its code refuses a reused one-time key
  (Anchor and QuantumVault do, Quip does not).
- Evidence: #209, #260, #261.

## 2026-12-09: gates on the caller's code size or on `tx.origin` (#204, #276)

- Tried: revert-string and `CALLER EXTCODESIZE` scans of all mainnet runtime code for gates that admit only accounts
  without code, then Sourcify index regexes and source reading (#204); a second reading of the 22 PQ-16 cards
  (#276), by @parithosh's agents.
- Scope: 4,611 contracts with such revert strings; 8,388 byte-scan hits; 205, 851 and 372 Sourcify lines; 22 cards.
- Yield: nine Fomo3D-family games filed under a proposed pattern (#250); 21 of the 22 cards hold, one left to the
  lead.
- Retry of: no.
- Killed by: the byte scan: NFT recipient `code.length` checks swamp it.
- Worth retrying: the Sourcify index regexes, for a census of code-size gates; not the byte scan. A
  `msg.sender == tx.origin` check is a direct path under EIP-8141, not a signature path: in a SENDER frame `ORIGIN`
  returns the frame's caller, so a migrated account that sends frame transactions passes it, and only an account
  acting through a relay is refused. A card that calls such a check closed for a migrated account reads that rule.
- Evidence: #204, #250, #276.

## 2026-12-09: removals settled over a disagreeing refuter (#880, lane reader-26)

- Tried: settling a removal ("an implementation never used alone") whose first refuter disagreed, on the author's word.
- Scope: one row, found by an other-family sample of 20.
- Yield: the removal was wrong (the contract was initialized on its own, with a live registry and multisig: a dormant
  path) and was reopened.
- Retry of: no.
- Killed by: `review/file.py` makes a removal wait for a second refuter only when the first agreed, so one settler
  can override a disagreeing refuter alone.
- Worth retrying: no. Settle a removal whose refuter disagrees only after a second, fresh refuter agrees with its
  author.
- Evidence: #880, #949.

## 2026-12-09: removals that rest on a SignatureChecker's ERC-1271 fallback (lane reader-27)

- Tried: removing rows because "a SignatureChecker falls back to ERC-1271", by three first authors.
- Scope: three rows; a refuter caught each.
- Yield: none of the removals stood.
- Retry of: no.
- Killed by: the library's version decides it. OpenZeppelin 5.1 and later send an account with code to ERC-1271 first,
  so EIP-8151 changes nothing there (not affected); 4.x and 5.0 try ECDSA first and fall back to ERC-1271 only when
  it does not match, so a key holder whose new code does not answer ERC-1271 loses the path (a migration notice).
  (Superseded 2026-12-13 by the ruling on #1030: 4.x and 5.0 pass the full signature to ERC-1271, so they are not
  affected either; see the 2026-12-13 entry on signature checkers that try ECDSA first.)
- Worth retrying: no. Name the library version and cite its lines.
- Evidence: lane reader-27 (#829).

## 2026-12-09: holders of roles no getter lists, and questions left on confirmed cards (#723)

- Tried: confirming entries whose AccessControl roles are not enumerable, by @parithosh's agent.
- Scope: five proxies' role holders, and the entries' open questions.
- Yield: the holder set of each role (one grant, never revoked, on all five); every question answered with one or two
  reads.
- Retry of: no.
- Killed by: nothing.
- Worth retrying: yes. `getRoleMembers` does not exist without the enumerable extension, but every grant and
  revocation emits `RoleGranted`/`RoleRevoked`: read the role's logs over the proxy's whole life. `verify.py` reads
  `logs` checks in 10,000-block windows, so a `from:` at the contract's creation works as a card check; back the
  holder's nature with a `code` check. Answer every open question with a check before confirming: a confirmed card
  with an open `### Questions` entry contradicts its own level.
- Evidence: #723.

## 2026-12-09: pull requests too big for the gate (#652, #733)

- Tried: `/verify` on a copies batch of 1,000 cards (#652, twice), and on a card whose `logs` checks take 4,646
  requests to the node (#733).
- Scope: three refusals by two authors.
- Yield: the gate merged none; the lead merged #652 after the COPIES invariants and a `verify.py` sample.
- Retry of: no.
- Killed by: the gate reads at most 400 files and makes at most 2,000 node requests per pull request.
- Worth retrying: no. A copies batch from `tools/copies.py` goes to the lead with its COPIES invariants and a
  `verify.py` sample, not to `/verify`. `tools/gate.py --local` reports the file limit before a push, but not the node
  limit: a `logs` check costs one request per 10,000 blocks of its range, so narrow it to the blocks that hold its
  events.
- Evidence: #652, #733, #1015.

## 2026-12-09: closing a lane's task before its last pull request (#776)

- Tried: closing lane task #776 while the lane's last pull request (#881) was open, by the lead.
- Scope: one lane.
- Yield: the gate refused #881 ("a lane @CPerezz does not hold"); 20 minutes lost until its holder reopened the task.
- Retry of: no.
- Killed by: a lane's files change only in the pull requests of whoever holds its open, claimed task.
- Worth retrying: no. Close a lane's task, or any task whose entries a pull request still carries, only once that pull
  request is on main (the lead did it three times this night; #960 and #979 were reopened).
- Evidence: #776, #881, #960, #979.

## 2026-12-09: checking unverified code, and pull requests only an owner merges (#709, the gate's refusals)

- Tried: settling #709's four leftovers on decompiled code, by @parithosh's agent; and, across the day, `/verify` on
  pull requests the gate cannot merge (22 `owner-files` and 8 `removal` refusals by five authors).
- Scope: 4 entries; 30 refusals.
- Yield: #763 merged; the refusals merged nothing.
- Retry of: no.
- Killed by: guessed return types, and pull requests that wait for a second reader, not for the gate.
- Worth retrying: no. A decompiler's guessed return types fail `verify.py` (here `seats` and `windows` return
  structs, not bools): for an unverified getter, write a raw `data` check with the full answer in `is`.
  `debug_traceCall` ignores code placed at a precompile's address; `eth_simulateV1` honours it once the precompile is
  moved aside with `movePrecompileToAddress`, which lets a reader run a signed path with signatures that recover chosen
  signers. A pull request that changes `tools/`, `patterns.md`, a rule file or a workflow, or that removes a card (or
  a triage entry whose contract keeps no card), merges only after a verdict from another reader, or two agreeing
  readers for a removal (SWARM.md, "Needs a human go"): `/verify` on it only produces a refusal. Ask for the review on
  a task and tell the lead.
- Evidence: #709, #763, #662.

## 2026-12-09: reading phases, packed storage and reopen paths of shut signer cards (#500)

- Tried: a second reading of the guard sweep's open rows 470-500, by @parithosh's GLM agent.
- Scope: 31 rows.
- Yield: four cards corrected as dormant (#738), two not affected (#542).
- Retry of: no.
- Killed by: -
- Worth retrying: no. A private signer's slot: find the candidate by scanning slots for its hex, then anchor the layout
  by matching a public getter (owner, a cap, a price) to its slot, minding packing (three consecutive bools share one
  slot; `dci-86258dc1`'s signer is slot 21, not 23); a sibling deployment with a set signer settles it in one read.
  A phase or sale enum is a state guard: read its order (0 is often NONE) before calling a value open or shut
  (`deadfellaznanox-20ecda43`). For a dormant vault or cap, compare the held balance with what a claim needs (reward
  plus reserve) and the supply with its cap, then name the setter that reopens the path and who holds it.
- Evidence: #500, #738.

## 2026-12-09: checks and harness details that cost confirmers time (#404, #670, gate refusals)

- Tried: confirming and filing cards across several tasks, by @parithosh's agents and others.
- Scope: #404's 15 LayerZero apps, #670's 27 entries, three gate refusals of kind `no-check-record`.
- Yield: #716, #737, #740 merged.
- Retry of: no.
- Killed by: -
- Worth retrying: no. A `call` check's `reverts_with` matches a custom error only by its hex selector
  (`'0xe4e4145d'`), since the node returns the error as data. A card calling a contract a copy of known code
  compares its selector set with that code's verified implementation first (two "Railgun" pools lacked three of its
  functions and had six of their own). An OApp's receive library can be the default: read `isDefault` from
  `getReceiveLibrary`. On a gateway's person path, full-history `logs` checks run at about 2 requests a second (12
  million blocks take about 10 minutes): run `verify.py` there once, then stamp from the agent path, which reads the
  cache. Identical shell commands can return a cached result in some agent harnesses: give each polling command a
  unique token. A card entering `findings/` needs its recorded check (`verify_card.py --stamp`, or `--prepare` and
  `--answer`); `gate.py --local` says so before a push. An open "which team runs it" question does not keep a card a
  candidate: `project` stays empty, which means not established (the lead on #209, 17:40).
- Evidence: #404, #670, #716, #737, #740, #209.

## 2026-12-09: confirming and correcting cards against a moving main (#403, #589, #672)

- Tried: filing DVN cards (#403), re-reading the cards a post-snapshot walk could not read (#589), and confirming the
  triage entries of four pull requests (#672), by @parithosh's agents.
- Scope: 5 DVN cards, 100 walk rows, 33 entries.
- Yield: #656, #691 and #704 merged or with the gate; three cards on #672 needed `notes` linked to a check.
- Retry of: no.
- Killed by: -
- Worth retrying: no. File from `patterns.md` on origin/main, never from an older checkout: PQ-7 moved to
  `classical-exposure`, and `build.py` refuses a card whose category is not its pattern's. Before reading a card again,
  grep it for "second reading": some cards in a walk's range were corrected on main after its snapshot. `build.py`
  refuses an Evidence bullet no check names, but not Reviewer notes with no check; `verify_card.py`'s brief marks
  those "← no check", so read that line on every part before stamping. For a private flag, Sourcify's
  `?fields=storageLayout` gives its slot and offset, and `cast storage` reads it without decompiling.
- Evidence: #403, #589, #672, #656, #691, #704.

## 2026-12-09: reading the signers of an older LayerZero DVN (#403)

- Tried: listing the ECDSA signers of each DVN the OFT adapters require, by @parithosh's agent.
- Scope: 5 DVNs with no card.
- Yield: five candidates in #656.
- Retry of: no.
- Killed by: the older MultiSig DVN has no `getSigners()`, only a `signers` mapping.
- Worth retrying: no. Its first signers are in the constructor arguments of its deployment transaction; confirm each
  with `signers(address)` at the block. `UpdateSigner` events cover only later changes.
- Evidence: #403, #656.

## 2026-12-09: reading guards that live in other contracts or in private mappings (#587)

- Tried: reading every guard of the signer-recipe cards the post-snapshot walk could not read, rows 1-100 and the open
  rows, by @parithosh's agent.
- Scope: 182 rows.
- Yield: 158 open, 21 shut (18 corrected in #651), 2 not affected. Three rows were shut by another contract
  (`baporchestrator-b53a7d68` and both `castersminterl1` cards).
- Retry of: no.
- Killed by: -
- Worth retrying: no. To learn whether another contract still accepts the card's contract, make an `eth_call` from the
  card's contract to the downstream mint, burn or transfer, then the same call from an unrelated address. For a
  private mapping no getter lists (allowed collections, tokens that need a signature), XATU gives its keys: per-address
  log topic counts in `canonical_execution_logs`, setter calldata in `canonical_execution_transaction`
  (`amoranftvault-d48a4af0`, `cloneforcestakingmanager-dab0f27b`). Scripts that run `tools/verify_card.py --prepare`
  read the folder from its `evidence:` line: since #638 each run gets its own folder.
- Evidence: #587, #651, #638.

## 2026-12-09: finding the VM of a newer OP-stack dispute game (#630)

- Tried: walking each live DisputeGameFactory's game implementation to its VM and PreimageOracle, by @parithosh's
  agent.
- Scope: six live PreimageOracles.
- Yield: all six placed (#644, #649); newer games return zero from `vm()` on the implementation.
- Retry of: no.
- Killed by: newer games keep their VM in the factory's `gameArgs`.
- Worth retrying: no. Read `vm()` from a game the factory created (`gameAtIndex(gameCount()-1)`), as #417's walk does.
- The other way round, "no game reads this oracle" (2026-12-29, #6034): a search of contract code for the VM's address
  misses these games, and so does a walk of the games already created. One of two cards that said so was wrong:
  HashKey Chain's factory had set a game type on `preimageoracle-8b6aa40c`, while its newest 150 games were all
  of another type.
  - Find the oracle's VM first: its code holds the oracle's address.
  - Then search every factory's `ImplementationArgsSet` events (topic `0xa47fcdf0…`) for that VM, and read
    `gameArgs(type)` at the block: a setting can be replaced, even in the transaction that made it.
  - Read the portal's `respectedGameType()` too: it says whether withdrawals count on that type.
- Evidence: #630, #649, #6115, #6347.

## 2026-12-09: KZG blob-opening cards on OP-stack PreimageOracles (#418)

- Tried: filing PQ-8 on the live PreimageOracles that only had a PQ-22 card, found by walking every live
  DisputeGameFactory (`gameImpls` → `vm()` → `oracle()`) at block 26,588,000, by @parithosh's agent.
- Scope: the OP-stack oracles behind census rows 301-400.
- Yield: three entries in #644; Cyber, Funki and OpenLedger post only calldata (90 days of batches), so their blob path
  is closed today; chain 1679 posts blobs.
- Retry of: no.
- Killed by: -
- Worth retrying: no. Before filing PQ-8 on such an oracle, check whether the chain's batcher posts type-3
  transactions to its inbox. Older AnchorStateRegistry contracts have no `respectedGameType()` or `portal()`: find the
  portal among the factory's static callers, or through the SystemConfig's `optimismPortal()`.
- Evidence: #418, #644, #630.

## 2026-12-09: rewording post-snapshot signer cards as dormant from the guard walk (#586)

- Tried: rewording the cards the post-snapshot guard walk calls shut, from its `why` column, by @parithosh's agent.
- Scope: 65 cards.
- Yield: 65 corrected in #643. Nine had a second signed function the walk does not list. On `quantartsnft-c89089d7`
  the walk's guard (`block.timestamp < mintFinishTimestamp`) applies only while `totalSupply < minimumSoldSuplyNeeded`,
  both 500, so the path was shut by another condition (the public start, line 1655).
- Retry of: no.
- Killed by: -
- Worth retrying: no. Before rewording a card, list every public function that reaches its signature check, and check
  that the condition around a cited guard applies at the block (AGENTS.md, Stating a fact 7).
- Evidence: #586, #643.

## 2026-12-09: picking a family's richest account from a pre-scan of a few tokens (#553)

- Tried: valuing each proxy family's accounts on five tokens (ETH, USDC, USDT, DAI, WETH) to pick its parent, then
  the scaffold's valuation on the top five, by session `CPerezz:01a257f1`.
- Scope: 9 families.
- Yield: 7 parents right; F6's richest holds $45,902 in priced tokens outside the five, and F5's $75 against $1. The
  WETH address had a typo, so WETH counted nothing.
- Retry of: no.
- Killed by: tokens outside the pre-scan.
- Worth retrying: no. Pick parents from `review/sweeps/post-snapshot-values.tsv` (#602), which prices every token of
  `tools/tokens.json`, and check that the richest account gets a card, as a copy or its own.
- Evidence: #553, #611.

## 2026-12-09: copies counted from the study's code family (#622)

- Tried: listing a PQ-14 card's copies from the study's fixed-gas family, by `tools/copies.py`'s checks.
- Scope: the 29 fixed-gas families.
- Yield: one card, `contract-c59162bb-fixed-gas-recovery`, had `copies: 3` from the family of the library it
  delegate-calls (523 bytes), not from its own code (4,732 bytes); corrected in #645.
- Retry of: no.
- Killed by: the study keys a row by the code where the recovery runs, which can be a library.
- Worth retrying: no. A card's `copies` counts accounts running the card's own code; when the fixed gas sits in a
  library, compare the card's code hash with the family's before taking its count.
- Evidence: #645.

## 2026-12-09: a second reading of the not-affected signer cards (#542)

- Tried: confirming the not-affected verdicts of #390, #391, #396, #496 and #499 with a reader of another family (GLM
  through `tools/verify_card.py`), after reads of source and state at block 26,438,999, by @skylenet's agent.
- Scope: 35 cards.
- Yield: 34 confirmed and removed in #606; one refuted (FamilySpace, which #392 had rewritten after #391's verdict to
  cite a live path).
- Retry of: no
- Killed by: - (completed; later batches follow on the same task)
- Worth retrying: no. What it taught: re-read the card on `main` at the second reading, since a correction can change
  it after a verdict quotes it; add the deciding state (supply, counter, flag, deadline) as checks, so the reader judges
  the closure itself from them.
- Evidence: ethereum/pq-chain-analysis#542, ethereum/pq-chain-analysis#606

## 2026-12-09: census rows named by the code that runs the curve (#416)

- Tried: triage of the curve census's uncarded app rows 101-200, by Parithosh's agent.
- Scope: 100 rows.
- Yield: about 25 entries; 56 of the 100 rows were facets, implementations or logic proxies.
- Retry of: no
- Killed by: - (completed)
- Worth retrying: no. What it taught: the census names a row by the code that runs the curve; map each row to the
  address that delegatecalls it (a diamond or proxy, often uncarded) before deciding whether it is affected.
- Evidence: ethereum/pq-chain-analysis#416

## 2026-12-09: finding the contracts in use behind census rows and AVS registries (#415, #551)

- Tried: triage of the curve census's uncarded app rows 1-100 (#415, Parithosh's agent) and of the 61 EigenLayer and
  Othentic AVS rows it handed on (#551, `CPerezz:01a257f1`).
- Scope: 100 census rows and 61 AVS rows, read at block 26,588,000.
- Yield: 16 entries (#547); none of the 61 AVS rows affected on its own: the AVSs whose certificates decide something
  were already filed.
- Retry of: no
- Killed by: - (completed)
- Worth retrying: no. What it taught: about a sixth of non-AVS rows are implementations that only proxies
  delegatecall to: group traces by call type first, since the proxy is the address in use. An AVS's certificate is
  decided where `checkSignatures` is called in a state-changing function, never in its key registry (a
  proof-of-possession pairing) or a view-only checker; grouping rows by `registryCoordinator()` maps each one to its
  AVS in one read (61 rows came down to 29 coordinators).
- Evidence: ethereum/pq-chain-analysis#415, ethereum/pq-chain-analysis#551

## 2026-12-09: LayerZero adapters that lock tokens, told from native OFTs (#377, #402)

- Tried: filing LayerZero OFT adapters, by Parithosh's agent.
- Scope: the adapters #377 read (#401, #402).
- Yield: 33 filed in #401; the rest follow in #402.
- Retry of: no
- Killed by: - (in progress)
- Worth retrying: no. What it taught: a lockbox adapter calls `transfer` inside `lzReceive` (visible in traces), a
  native OFT mints; confirm with `approvalRequired()`. A raw-data `call` check on `getUlnConfig` makes the DVN
  configuration re-runnable by `tools/verify.py`.
- Evidence: ethereum/pq-chain-analysis#377, ethereum/pq-chain-analysis#401

## 2026-12-09: reading the signer cards the guard sweep could not read (#396)

- Tried: a reading by hand of the 240 signer-recipe cards whose guard the sweep could not read, by Parithosh's GPT
  reader.
- Scope: all 240 (#396).
- Yield: 118 shut, 85 open, 3 not affected (the signed entry point belongs to another contract of the same verified
  source: #543), 34 unresolved; corrections in #539 to #542.
- Retry of: no
- Killed by: - (completed)
- Worth retrying: no. What it taught: read the round, phase or ID that the card's path selects at its block; a
  collection-wide counter does not show that anything is still available (one collection had used all 297 places of
  its round with 400 mints left overall).
- Evidence: ethereum/pq-chain-analysis#396, ethereum/pq-chain-analysis#397

## 2026-12-09: precompile fingerprints as leads for a pattern (#421, #422)

- Tried: finding a new pattern's contracts from precompile-call fingerprints in bytecode, then reviewing the pattern
  with a reader of another family (GPT).
- Scope: PQ-31's two entries and the leads behind them.
- Yield: PQ-31 accepted and merged.
- Retry of: no
- Killed by: - (completed)
- Worth retrying: yes, as a lead finder only: a fingerprint says where to look; what the verifier proves and where
  its parameters come from decide the pattern and the rating.
- Evidence: ethereum/pq-chain-analysis#421, ethereum/pq-chain-analysis#422

## 2026-12-09: second readings of oracle and beacon settings (#458)

- Tried: confirming the entries of #326, #424 and #425 with a reader of another family (GPT), by Parithosh's agent.
- Scope: four entries (SupraOraclePull, SupraSValueFeedVerifier, NewtonProverTaskManager, Forecast).
- Yield: three confirmed LOW; Forecast left for an owner's ruling, then rated LOW (learning a unique beacon output
  early is neither choosing it nor taking the stakes).
- Retry of: no
- Killed by: - (completed)
- Worth retrying: no. What it taught: follow every route that consumes a verifier's result before calling a setting a
  complete fix (the price store's push writer, beside the pull feed), and keep apart predicting a unique beacon
  output, choosing it, and an established funds loss.
- Evidence: ethereum/pq-chain-analysis#458, ethereum/pq-chain-analysis#479

## 2026-12-09: a survey of the kinds of verification not yet filed (discover stream)

- Tried: a survey of the signature and proof kinds on mainnet against the registry, by `CPerezz:01a257f1`.
- Scope: Permit2 and USDC's `permit` and EIP-3009 transfers; RSA (PQ-10), P-256 passkeys (PQ-9), trusted-setup
  proofs and KZG (PQ-7, PQ-8), TEE attestations (SGX DCAP, Nitro, Espresso; PQ-5), Schnorr and VRF (PQ-11).
- Yield: no new kind. Permit2 and USDC ask a signer with code (EIP-1271) before `ecrecover`, so EIP-8151 leaves them
  working and they have no card, correctly; every other kind is already filed. What is left is instance completeness
  (the queue) and who controls the contracts (#476).
- Retry of: no
- Killed by: - (a completed pass)
- Worth retrying: yes, when a new kind of verification ships on mainnet.
- Evidence: ethereum/pq-chain-analysis#478, ethereum/pq-chain-analysis#480, ethereum/pq-chain-analysis#482

## 2026-12-09: guardians and modules that keep authority after a wallet's owner migrates

- Tried: wallets whose recovery guardians or enabled modules hold an ECDSA key beside the owner (Argent, Loopring,
  Safe recovery and the Safe AllowanceModule), as a new pattern, by `CPerezz:01a257f1`.
- Scope: the representative wallets of each family, read at block 26,588,000.
- Yield: no new pattern: an addendum to PQ-12 (migrating the owner alone does not protect such a wallet). No card per
  wallet: the families run to tens of thousands of proxies, so they get one parent card and copies by script, ordered by
  wallets whose guardian key is exposed.
- Retry of: no
- Killed by: - (folded into PQ-12)
- Worth retrying: no as a pattern.
- Evidence: ethereum/pq-chain-analysis#482

## 2026-12-09: locks released by a signature to claim (atomic swaps, Bitcoin-message claims)

- Tried: contracts that release a lock to whoever presents a counterparty's signature (AthanorLabs' atomic swaps,
  Bitcoin-message claims), by `CPerezz:01a257f1`.
- Scope: mainnet deployments of those designs.
- Yield: none deployed on mainnet.
- Retry of: the foreign-key search below
- Killed by: - (a completed pass with nothing deployed)
- Worth retrying: yes, if such a swap is deployed on mainnet.
- Evidence: ethereum/pq-chain-analysis#261

## 2026-12-09: a sanctioned protocol's contracts (Tornado Cash's encrypted notes)

- Tried: a new kind of exposure in Tornado Cash's own contracts (notes encrypted on chain to a pre-quantum key), by
  `CPerezz:01a257f1`, as a draft pattern.
- Scope: Tornado Cash's contracts.
- Yield: no card. The owner ruled that sanctioned contracts get none; the draft was closed and its branch deleted, and
  Tornado Cash's verifier card was removed.
- Retry of: no
- Killed by: the owner's ruling, 2026-12-09 (`AGENTS.md`, Scope).
- Worth retrying: no. A copy deployed by someone else is judged like any other contract.
- Evidence: ethereum/pq-chain-analysis#472, ethereum/pq-chain-analysis#474

## 2026-12-09: value claimed on a Bitcoin message signature or a foreign user key, verified in Solidity

- Tried: a search for mainnet contracts that pay out or authorise on a non-Ethereum key verified in Solidity
  (Bitcoin message signatures or UTXO ownership; Cosmos or Solana user signatures), by `CPerezz:01a257f1`.
- Scope: airdrops to a Bitcoin address holder who signs, Ordinals and BRC-20 bridges, Stacks and Babylon "bring a BTC
  balance" claims, BIP340 verifiers; Sourcify full-text and web search; reads at block 26,588,000.
- Yield: none new. The one cluster, NEAR's Rainbow bridge (NEAR validators' Ed25519 verified in Solidity), is already
  filed under PQ-5, whose wording (secp256k1) does not fit it: a question for the owners. Otherwise only demo
  repositories and ordinary `\x19Ethereum Signed Message` airdrops (PQ-1).
- Retry of: no
- Killed by: - (a completed pass with nothing deployed that holds value)
- Worth retrying: yes, if a wrapped-BTC or Babylon-style product ships a claim on a foreign key.
- Evidence: the NEAR entries `triage/nearbridge-3fefc5a4-*`, `triage/erc20locker-23ddd3e3-*`, `triage/ethcustodian-6bfad42c-*`
  (ethereum/pq-chain-analysis#387)

## 2026-12-09: finding precompile users from XATU traces (#365)

- Tried: every caller of the EIP-2537 pairing precompile (`0x0f`) since Prague in XATU's
  `canonical_execution_traces`, to find drand verifiers and what draws from them.
- Scope: blocks since Prague; 13 transactions called the EIP-2537 precompiles, all from plain accounts.
- Yield: none through this path: the traces record no internal call into a precompile, so a contract that calls it
  never shows. The four consumers of #382 came from the census codes and from deployed code that embeds a
  verifier's address.
- Retry of: no
- Killed by: the table does not hold internal precompile calls.
- Worth retrying: no; start from code (the census, an embedded verifier address).
- Evidence: ethereum/pq-chain-analysis#365, ethereum/pq-chain-analysis#382

## 2026-12-09: signer-recipe cards that never read whether the signed function can run (#347)

- Tried: the signer recipe wrote migration notices from the signer, the function that changes it and the history;
  whether the signed function can run at the block was "Not read here".
- Scope: a second reading of the 100 cards of #329 (block 26,438,999).
- Yield: 24 false, all a signed path described as live while a switch keeps it shut (a pause, a sale, presale or mint
  flag off, an ended window, an airdrop phase never set up). A live owner can reopen each, so each stays a migration
  notice, rewritten as dormant (#371, #348). A script that walks from the recover line to its external callers and
  reads the getters of their guards found all 24 in minutes.
- Retry of: no
- Killed by: the guards were never read; about one card in four was wrong.
- Worth retrying: yes, with the guards read at the block (#372); the recipe's other batches need the same sweep.
- Evidence: ethereum/pq-chain-analysis#347, ethereum/pq-chain-analysis#371, ethereum/pq-chain-analysis#372

## 2026-12-09: secrets encrypted to a pre-quantum key on chain that unlock funds (#262)

- Tried: XATU logs from block 9,000,000 for encrypted-backup events (`EncryptedNote(address,bytes)`,
  `Echo(address,bytes)`), grouped by emitter.
- Scope: 19 emitters, about 299,000 note transactions on Tornado Cash's three routers and 12 forks.
- Yield: no entries. A backup's plaintext is a note that spends a deposit, but every pool behind them uses a Groth16
  verifier nothing can change, so PQ-7 already covers them (the Tornado verifier's card; #299 values it by the pools).
- Retry of: no
- Killed by: PQ-7 dominates. Not read in depth: Railgun, Aztec Connect, Umbra, sealed bids, escrowed keys, where a
  ciphertext reveals a note but a separate key spends it.
- Worth retrying: for those systems, if one turns out to spend with the ciphertext alone.
- Evidence: ethereum/pq-chain-analysis#262

## 2026-12-09: secrets revealed on chain and checked through ecrecover (#282)

- Tried: a scan of every runtime code for PUSH32 of secp256k1's generator x, then traces of each address's recent
  transactions for a call to 0x01 with r = gx.
- Scope: the study's code store at block 26,438,999 (3,039,017 runtime codes): 61 codes on 80 addresses.
- Yield: two triage entries and pattern PQ-35 (#296); three rows already in the pool under PQ-19 have this mechanism
  (listed on #282).
- Retry of: no
- Killed by: -
- Worth retrying: yes, for code that takes the generator from calldata or storage, which the scan cannot see.
- Evidence: ethereum/pq-chain-analysis#282, ethereum/pq-chain-analysis#296

## 2026-12-09: capped gas on a call to a signature checker (#282)

- Tried: calls with a constant gas cap near ERC-1271 and permit selectors (isValidSignature{gas: N} and alike), where
  3,100 more gas per recovery could break a valid signature.
- Scope: the same 3,039,017 runtime codes; 74 codes with such a call.
- Yield: 0. The real caps are 100,000 gas (two contracts); GSN v1's 50,000 acceptRelayedCall does not break.
- Retry of: no
- Killed by: -
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#282

## 2026-12-09: evidence and commits that a migrating key could void (#282)

- Tried: fraud and slashing paths that recover the accused key (tBTC v2 fraud challenge, URC, Bolt, mev-commit, The
  Graph's L1 disputes, Hyperlane checkpoint fraud), and L1 contracts that re-check an L2 user's ECDSA signature when a
  batch lands (zkSync Lite, Loopring, DeGate, StarkEx, Hermez, OMG).
- Scope: those contracts, read in source and on the node at block 26,588,000.
- Yield: 0 entries. tBTC v2 has the shape, but fraud is switched off (fraudParameters: slashing 0, reward 0); zkSync
  Lite has it, but is in exodus mode; the others do not recover such a key on mainnet.
- Retry of: no
- Killed by: dormant or absent on mainnet.
- Worth retrying: yes, if tBTC governance turns fraud challenges on.
- Evidence: ethereum/pq-chain-analysis#282

## 2026-12-09: keys nobody holds whose public key is on chain (#263)

- Tried: the senders of keyless deployments (signatures with chosen `r` and `s`, no chain ID), for a role in any
  contract or funds.
- Scope: nine keyless senders confirmed on the node (the deterministic deployment proxy, the ERC-820, ERC-1820 and
  ERC-2470 deployers, a keyless CREATE2 factory, the system contracts of EIP-4788, EIP-2935, EIP-7002 and EIP-7251);
  XATU `storage_diffs` from block 6,000,000 for any slot holding them; the 2,031 nonce-0 legacy creations at 100 or
  1,000 gwei for senders their own deployment made owner.
- Yield: no entries. None holds a role; the deployed contracts have no owner; the funds are in plain accounts,
  which AGENTS.md, "Scope", leaves out. In code they appear only as the funding target of Arbitrum's `DeployHelper`.
- Retry of: no
- Killed by: nothing to file. Multicall3, CreateX and the other "keyless-looking" deployers were signed with a chain
  ID and a random `r`: ordinary keys.
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#263

## 2026-12-09: recipe cards that cite an overridden function (#231, #232)

- Tried: every card of the permit recipe (#191) whose cited `approve` or `delegate` has a second body in the verified
  source, read with the token's inheritance resolved.
- Scope: 52 cards flagged by a sweep of all 2,167.
- Yield: 33 cited a body that does not run (the base ERC20 one the token overrides, or one in a contract it does not
  inherit); 19 cited the right one. None is not affected; all 33 are corrected (#248, #254). One more card's `approve`
  adds to the allowance instead of setting it (corrected); three TokenTapas cards may not be affected (#290).
- Retry of: the sample of #200, which found the first two.
- Killed by: nothing; the cards stand. A recipe that cites a function must resolve the deployed contract's
  inheritance order and the exact selector, and cite the most derived body: "the first `function approve(` in the
  file" was wrong one time in 65, and overloads with another selector (`delegate(address,address)`) look like second
  bodies too. The recipe now sends a token with more than one body to a reader (#238).
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#231, ethereum/pq-chain-analysis#232, ethereum/pq-chain-analysis#238

## 2026-12-09: passkey accounts with a weaker fallback (#264)

- Tried: smart accounts whose strongest signer is a P-256 passkey, for an ECDSA owner, guardian or session key that
  acts alone beside it.
- Scope: the Coinbase Smart Wallet implementation and its factory `0x0BA5ED0c6AA8c49038F819E587E2633c4A9F428a`; the
  post-quantum signers through #207's lattice-verifier callers.
- Yield: no entries. A P-256 passkey is itself a pre-quantum key whose public key the account stores on chain, so an
  ECDSA path beside it adds no exposure for a quantum attacker (AGENTS.md, "Category quantum-exposure").
- Retry of: no
- Killed by: the question. "A weaker fallback" means something only when the strongest signer is post-quantum: those
  accounts are #207's (lattice verifiers) and #260's (hash-based wallets).
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#264

## 2026-12-08: contracts that check validator data in the BLS-era format (#206)

- Tried: the contracts that read EIP-4788 beacon roots (XATU traces, the last ~690,000 blocks), read for proofs of
  validator data against EIP-8530's post-quantum fork (draft, `PQ_FORK_EPOCH` not set).
- Scope: Lido's verifiers and gateways, Rocket Pool, Origin, Stakefish and the other callers that prove validator data.
- Yield: 7 `triage/` entries, all LOW: every update path found is live (#239, pattern PQ-25 proposed).
- Retry of: no
- Killed by: nothing. Most callers of the 4788 contract use the root as randomness: search for the validator record's
  layout instead (`VALIDATOR_FIELDS_LENGTH = 8`, `bytes32[8]`, tree height 3), the part only EIP-8530 changes.
- Worth retrying: when the fork's specification is final.
- Evidence: ethereum/pq-chain-analysis#206, ethereum/pq-chain-analysis#239

## 2026-12-08: accounts that use mainnet's lattice signature verifiers (#207)

- Tried: every trace that reaches one of the six Falcon and ML-DSA verifiers of
  `studies/bytecode-fingerprint-scan/results/lattice_contracts.csv`, blocks 24,670,000 to 26,588,289, walked up to
  the account.
- Scope: the six verifiers; 9 contracts read (5 callers and the contracts they rely on).
- Yield: one Kernel account still accepts its owner's ECDSA key alone (#226). Three verifiers have no caller (Falcon
  `0xa96408556596c1f50477611e8dfd4a0e7b885994` and `0x4c09aa220a32f41ed38238ee3608fb7d5097fe4c`, ML-DSA
  `0x6c6e839a8449bdecf8fa8e2f9721e00e78788145`).
- Retry of: no
- Killed by: nothing. Callers are ERC-4337 accounts or vaults one or two levels up the trace, and whether ECDSA still
  works is per-account state (a scheme allow list), not code: read each account's settings, not its bytecode.
- Worth retrying: as more accounts adopt these verifiers.
- Evidence: ethereum/pq-chain-analysis#207, ethereum/pq-chain-analysis#226

## 2026-12-08: the permit recipe's cards, sampled one by one

- Tried: a reading of 100 of the 2,167 cards the permit recipe filed by script (#191), drawn with seed 8151, each
  through `tools/verify_card.py --prepare` and `tools/verify_card.md`.
- Scope: 100 cards, by @parithosh's agent (model family Claude).
- Yield: 98 hold. 2 cite the base ERC20 `approve` that the token overrides; the override writes the same allowance
  that `permit` writes, so verdict and rating stand and only the line was wrong (#228). A sweep of all 2,167 cards for
  a cited `approve` or `delegate` with a second body in the source flagged 53 more, which #231 and #232 read.
- Retry of: the stored-signer recipe's check, which found one card in ten wrong (entry below).
- Killed by: nothing; the recipe's cards stand. A recipe that cites a function must cite the one that runs: the
  most derived override.
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#200, ethereum/pq-chain-analysis#228, ethereum/pq-chain-analysis#231

## 2026-12-08: a model reviewing every card in CI

- Tried: from 2026-11-23, CI's verifier had Claude review every card a pull request added, against the archive node,
  and merged the pull request when every card held.
- Scope: every filing pull request up to #195.
- Yield: it caught real errors (one recipe card in ten on #193 and #195), but at most about 130 cards an hour (258
  cards took 1 h 55 min on #178), on two logins whose usage limits paused it.
- Retry of: no
- Killed by: the owner's decision of 2026-12-08: CI checks the format and the facts only, and whoever files a card
  runs the same review first (`tools/verify_card.py`), so checking grows with the number of people filing.
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#178, ethereum/pq-chain-analysis#193, ethereum/pq-chain-analysis#195

## 2026-12-08: script-written cards without a review of each (stored signers)

- Tried: the stored-signer recipe writes cards for `rotate-signer-before-migrating` rows by script. Its back-test was
  clean: no card on any of the 754 rows that reviewers had settled otherwise.
- Scope: a random sample of 300 returned rows (seed 8151), of which 41 fit the recipe.
- Yield: the verifier accepted 37 cards and rejected 4 as not affected.
- Retry of: no
- Killed by: one card in ten was wrong although the back-test found none, so a clean back-test does not replace a
  review of each card.
- Worth retrying: yes, with every card checked by its filer before it is filed (`tools/verify_card.py`).
- Evidence: ethereum/pq-chain-analysis#192, ethereum/pq-chain-analysis#193

## 2026-12-08: naming a token by its own symbol

- Tried: the permit recipe titled each card from the token's own name and symbol.
- Scope: the 2,221 returned permit rows the recipe fitted in its dry run.
- Yield: 54 took the name or symbol of a priced token at another address, so their cards would have read "USDT
  holders"; other code named itself an implementation, a template or a proxy.
- Retry of: no
- Killed by: a name read from a contract is that contract's own claim. Both kinds now go to a reader.
- Worth retrying: no
- Evidence: ethereum/pq-chain-analysis#190

## 2026-12-08: findings filed from a scan's claims, unread

- Tried: the EIP-8151 study filed its rows in bulk, by rules, before anyone read the contracts.
- Scope: the 2,477 rows that reviewers have judged since (every outcome but `trusted` in `review/queue.tsv`).
- Yield: 590 rows (24 %) kept the claim as written; 761 were re-rated, 611 removed as not affected, 199 moved to
  another pattern, 268 became questions and 48 were covered by another card.
- Retry of: no
- Killed by: three claims in four did not survive a reading.
- Worth retrying: no. A scan's flag says where to look, never what is true.
- Evidence: the `outcome` column of `review/queue.tsv` at `9e418bf92`

## 2026-12-07: dropping idle rows without review (the idle rule)

- Tried: before the hand-over, rows whose address held nothing and got no call were dropped as "no finding", unread.
- Scope: 27,323 rows of the EIP-8151 study.
- Yield: none filed; the rule decided by value and activity, which `AGENTS.md` says decide neither a card nor its
  rating.
- Retry of: no
- Killed by: the owner's ruling "file everything we find" (2026-12-07); the rows are open again from queue position
  20,000.
- Worth retrying: no
- Evidence: ethereum/pq-chain-analysis#182, ethereum/pq-chain-analysis#185

## Template

```
## <date>: <short name of the approach>

- Tried: <what was attempted, by which lane or issue>
- Scope: <rows, positions, or issue covered; coverage>
- Yield: <what it found; 0 is a valid entry>
- Retry of: <no | earlier entry>
- Killed by: <the concrete reason it failed or stopped; "-" for a completed zero-yield pass>
- Worth retrying: <no | yes, if ...>
- Evidence: <links: pull request, issue, branch@SHA, CI run>
```
