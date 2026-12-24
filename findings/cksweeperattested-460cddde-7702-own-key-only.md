---
id: cksweeperattested-460cddde-7702-own-key-only
format: 2
title: Deposit account's sweeps need its own key; real code would lock deposits
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this deposit account moves to real code: its sweeps accept only its own key.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x460cddde8440e8ed1ac45132818878190576d8a1'
  name: CkSweeperAttested
  code: verified
  code_url: https://etherscan.io/address/0x939743e3d48eb541317b2c6ad862f5283899023b#code
  copies: 4
  family: '0x89b7d619d78500d0610484da0ed0da116db53754c48b37e5cc259051abbe534d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep this deposit account on its EIP-7702 delegation, or sweep it and stop using it, before giving the account
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x460cddde8440e8ed1ac45132818878190576d8a1'
  is: delegation
  target: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  says: the account holds an EIP-7702 delegation to the sweeper logic
  for:
  - action
  - justification
  - what
- id: rec-erc20
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  lines:
  - 71
  - 74
  has: ecrecover(_attestationDigest(principal, subaccount), v, r, s) == address(this)
  says: sweepErc20 requires the signature to recover to the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-eth
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  lines:
  - 86
  - 90
  has: ecrecover(_attestationDigest(principal, subaccount), v, r, s) == address(this)
  says: sweepEth requires the same own-key signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: helper-eth
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  line: 93
  has: 'ICkDeposit(HELPER).depositEth{value: balance}(principal, subaccount);'
  says: after the check, the account's ETH balance goes to the deposit helper
  for:
  - evidence-1
  - what
- id: receive
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  lines:
  - 51
  - 53
  has: receive() external payable
  says: the account accepts plain ETH deposits
  for:
  - action
  - what
- id: no1271
  selector: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the sweeper logic has no ERC-1271 function
  for:
  - what
- id: name
  source: '0x939743e3d48eb541317b2c6ad862f5283899023b'
  file: CkSweeperAttested.sol
  line: 34
  has: contract CkSweeperAttested {
  says: the account's delegate code is the verified contract CkSweeperAttested
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-460cddde, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 deposit account delegated to the verified CkSweeperAttested: its sweeps move funds
    only on a signature that recovers to the account itself, with no stored key or ERC-1271 path. Re-rated from
    LOW to INFORMATIONAL (PQ-20), a migration notice; confirmed. The refuter agreed; the reader then added the delegate''s
    name, backed by its verified source.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sweepErc20 and sweepEth move funds only when ecrecover returns address(this) (rec-erc20, rec-eth); no ERC-1271 (no1271); the account delegates to this logic (deleg); name backed (name)"
  claims: "87319b8d23989c453965992cbe6a733d6bfd70971e6fa62e0873a9763a65049f"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "a50a15a6ffa2df0aa909cadddf09060bf4aaf6bd94166a50abefece8167dde6a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "7c67f690bbf53f86a2f571cb43ab63930a58d2419def62670ce3f1104f6c2e21"
related: []
---

## What happens

This account delegates to sweeper logic that sends its ETH and tokens to a deposit helper only with a signature that recovers to the account itself. If the account takes this logic as real code, that signature stops counting and deposits stay locked; the delegation keeps working.

## Evidence

- [sweepErc20 and sweepEth](https://etherscan.io/address/0x939743e3d48eb541317b2c6ad862f5283899023b#code) move the balance only when the signature recovers to the account's own address.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to CkSweeperAttested. sweepErc20 (lines 63-82) and sweepEth (lines 86-95) require ecrecover over a digest of chain id, the immutable HELPER, principal and subaccount to equal address(this), then approve and deposit each token balance, or send the whole ETH balance, through HELPER. The batch functions (lines 99-116) only call these on each deposit account. receive() (lines 51-53) accepts ETH at any delegated account. Nothing else moves funds: the contract has no stored key, no owner and no ERC-1271 path. The source comment (lines 27-29) says the deposit key is produced by the minter via threshold ECDSA. Under EIP-8151 a delegation still recovers, so sweeps work as long as the account keeps it; with real code, ecrecover returns no address for it, the sweeps revert, and EIP-3607 stops the account sending transactions itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path beside the own-key check: the verified source has none (lines 34-123), and the implementation's code lacks the ERC-1271 selector (check no1271).
- Ruled out: a fixed gas amount on the recovery: the source calls ecrecover as a Solidity builtin, which forwards the gas it needs.
- Ruled out: citing the family's replay 0x1196ea9bf32a1e0702fe8be852d6f386cf399804eadb1cb6cb56844a61238cad: it sweeps another account (0x4fb16d994cbd342c4e8eb30b87764390d1885020) running the same code, and it succeeds under EIP-8151 because that account keeps its delegation; it is not cited for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 5 -> 4, every account on the delegate at block 26,438,999 (#3670).
