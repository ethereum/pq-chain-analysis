---
id: contract-73d8492c-7702-own-key-only
format: 2
title: BatchCallAndSponsor account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x73d8492cc8a701bc2195252f23e448b00b38dc20"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6e1439ceefd2be5faa43825bf820dd9947c67f8f#code
  proxy_of:
  copies: 5
  family: '0xe8bb7fbd2b32a47b7a0bda8c94739be511bc31ce15de64d1f04469d760ff20b2'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x73d8492cc8a701bc2195252f23e448b00b38dc20'
  is: delegation
  target: '0x6e1439ceefd2be5faa43825bf820dd9947c67f8f'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x73d8492cc8a701bc2195252f23e448b00b38dc20'
  is: 9
  says: 'the account''s transaction nonce is 9: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73d8492cc8a701bc2195252f23e448b00b38dc20'
  is: '11872596884021'
  says: the account holds 0.0000119 ETH
  for:
  - evidence-3
- id: name
  source: '0x6e1439ceefd2be5faa43825bf820dd9947c67f8f'
  file: EIP7702Batch.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x6e1439ceefd2be5faa43825bf820dd9947c67f8f'
  file: EIP7702Batch.sol
  lines:
  - 59
  - 60
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0x6e1439ceefd2be5faa43825bf820dd9947c67f8f'
  file: EIP7702Batch.sol
  line: 72
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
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
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73d8492cc8a701bc2195252f23e448b00b38dc20'
  is: '39946'
  says: the account holds 0.039946 USDT
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP7702Batch.sol requires recovered == address(this) (lines 59-60) and msg.sender == address(this) (line 72); the USDT balance matches the block"
  claims: "4e29d9ea2b66cb4a3d24fe0e7b4738c540378882fed7ad904b8f71948a6d41c2"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x6e1439ceefd2be5faa43825bf820dd9947c67f8f?tab=contract) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://eth.blockscout.com/address/0x6e1439ceefd2be5faa43825bf820dd9947c67f8f?tab=contract) runs an unsigned batch only on the account's own call, and stores no other key, owner or module.
- The [account](https://etherscan.io/address/0x73d8492cc8a701bc2195252f23e448b00b38dc20) delegates to this logic, has nonce 9 and holds 0.0000119 ETH and 0.039946 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x6e1439ceefd2be5faa43825bf820dd9947c67f8f (verified on Sourcify/Blockscout/Routescan as EIP7702Batch.sol, not on Etherscan). execute(calls, signature) (0x6171d1c9, lines 48-63) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) (0x3f707e6b, lines 71-74) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 5 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x6e1439ceefd2be5faa43825bf820dd9947c67f8f)
- the delegate 0x6e1439ceefd2be5faa43825bf820dd9947c67f8f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x73d8492cc8a701bc2195252f23e448b00b38dc20: not verified
- Sourcify/Blockscout/Routescan for 0x6e1439ceefd2be5faa43825bf820dd9947c67f8f: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Source read (EIP7702Batch.sol): every signed path compares the recovered address with address(this) (lines 59-60); the unsigned path requires msg.sender == address(this) (line 72); the only storage is the nonce.
- Ruled out: another key, owner or module: the contract has no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Copies: 5 accounts delegate to 0x6e1439ceefd2be5faa43825bf820dd9947c67f8f at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the Evidence now links the delegate's verified source on Blockscout; balance check now names the priced token it holds; `copies` (5) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 5, every account on the delegate at block 26,650,000 (#3670).
