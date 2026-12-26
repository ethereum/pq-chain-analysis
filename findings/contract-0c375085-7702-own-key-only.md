---
id: contract-0c375085-7702-own-key-only
format: 2
title: RelayExecutor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf'
  code: verified
  code_url: https://etherscan.io/address/0x00000000000f75216f9a9f23d82c287aa2446bf9#code
  copies: 4
  family: '0xd6d49957ea906dad7af2dfd4990dda59d0374d3447e5ce4d31f3e083abf4b1e3'
value:
  usd: 4311
  whose: operator
  basis: held
activity:
  txs_90d: 18
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf'
  is: delegation
  target: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  says: the account's code is an EIP-7702 delegation to RelayExecutorPartialReverts
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf'
  is: 30
  says: the account's nonce is 30
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf'
  is: '2388674057935097937'
  says: the account holds 2.39 ETH
  for:
  - evidence-3
  - what
- id: name
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: contracts/relay/RelayExecutorPartialReverts.sol
  line: 21
  has: contract RelayExecutorPartialReverts is RelayExecutor {
  says: the verified logic is RelayExecutorPartialReverts
  for:
  - what
- id: own
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: contracts/relay/RelayExecutor.sol
  line: 36
  has: bool success = ECDSA.recoverCalldata(hash, signature) == address(this);
  says: its ERC-1271 answer is yes only for a signature by the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: solady/src/accounts/ERC7821.sol
  line: 186
  has: require(msg.sender == address(this));
  says: a batch with no opData runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: opdata
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: solady/src/accounts/ERC7821.sol
  line: 190
  has: revert();
  says: a batch with opData reverts
  for:
  - evidence-2
  - what
- id: selfbob
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: contracts/relay/RelayExecutorPartialReverts.sol
  line: 37
  has: require(msg.sender == address(this));
  says: a batch of batches runs only when the account calls itself
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: relay-src
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: contracts/relay/RelayExecutor.sol
  line: 11
  has: enabling reliable log attribution by the relay
  says: the logic is built for a relay, which attributes logs to its queue items
  for:
  - whose
- id: relay-queue
  source: '0x00000000000f75216f9a9f23d82c287aa2446bf9'
  file: contracts/relay/RelayExecutor.sol
  line: 16
  has: item becomes its own sub-batch
  says: the relay turns each queue item into a sub-batch run by the account
  for:
  - whose
- id: selftx
  tx: '0x5ed042d2ff09dfd40e2cf708f6e992a19052b546f30a1dc026217b6c21b7c485'
  to: '0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf'
  ok: true
  says: the account's latest batch went to itself and succeeded, which the self-call check allows only from the
    account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c375085, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is wrong; set value.whose to operator: the account is a relay''s sender running
    relay executor logic that processes queue items from itself, so its 2.39 ETH is the relay operator''s working
    money. (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-20), impact funds-locked. The account (nonce 30, 2.39
    ETH) delegates by EIP-7702 to RelayExecutorPartialReverts, whose ERC-1271 answers only for the account''s own
    key and whose batches run only on a self-call; taken as real code, it would lock the ETH. Correction by the
    reader, on the refuter''s objection: whose users to operator, because the logic is built for a relay that turns
    queue items into batches the account sends to itself (RelayExecutor.sol lines 11, 16), so the ETH is the relay
    operator''s working money; the refuter''s relay-src, relay-queue and selftx checks added. Project empty (Art
    Blocks only in an explorer tag).'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers only address(this) (RelayExecutor.sol:36) and execute needs msg.sender==this (ERC7821.sol:186, PartialReverts:37); 7702 delegation confirmed on node"
  claims: "af4d981a83da26ee4db05c352d42f840f8eabfb735e9c9ad83a686e5b47b2bc4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "be4617369c43a1c3a95314dd39e7c3c3919baf76ddfeafad7ea79c3a7efb7c51"
related: []
---

## What happens

This account runs RelayExecutorPartialReverts through an EIP-7702 delegation, which keeps working. It answers ERC-1271 only for its own key, and runs batches only when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000000000f75216f9a9f23d82c287aa2446bf9#code) answers ERC-1271 requests only for signatures that recover the account itself.
- Its [batch execute](https://etherscan.io/address/0x00000000000f75216f9a9f23d82c287aa2446bf9#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0x0c37508508ac49a9f1ca1eed2303a8a3a557bebf) delegates to this logic, has nonce 30 and holds 2.39 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to RelayExecutorPartialReverts 0x00000000000f75216f9a9f23d82c287aa2446bf9 (verified, stateless, no storage). isValidSignature (RelayExecutor.sol lines 32-42) answers yes only when ECDSA recovers address(this) (line 36). ERC7821 execute with plain batches requires msg.sender == address(this) and reverts on any opData (ERC7821.sol lines 186 and 190); batch-of-batches also requires msg.sender == address(this) (RelayExecutorPartialReverts.sol line 37) before self-calling execute per bundle. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so its ERC-1271 answers would all be no, and EIP-3607 would stop it sending the self-call that moves funds: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: another key, owner or module: the logic has no storage and every signed path compares the recovered address with address(this) only (RelayExecutor.sol line 36).
- Ruled out: an entry point or opData signer: execute reverts on any opData (ERC7821.sol line 190) and otherwise needs msg.sender to be the account (lines 186, and RelayExecutorPartialReverts.sol line 37).
- Ruled out: a break with nobody migrating: the recovery uses Solady ECDSA with all gas forwarded, the account keeps its delegation, and the dossier lists no replays for this code.
- Ruled out: the Etherscan tag 'deployed by Art Blocks: Deployer' is not backed by source or chain, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 5 -> 4, every account on the delegate at block 26,438,999 (#3670).
