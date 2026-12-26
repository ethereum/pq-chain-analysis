---
id: contract-aca479ac-7702-own-key-only
format: 2
title: Account's signed transfers stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc#code
  proxy_of:
  copies: 4
  family: '0x715c8330fb5f0f53b4ecb455920cff3eae5dadda6e27186101774a0707a368cd'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: delegation
  target: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: '3286957613000'
  says: the account holds 0.0000033 ETH
  for:
  - evidence-3
- id: sel
  selector: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  fn: batchTransactions(address,address[],uint256[],bytes[],uint256[],bool,uint256,bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: sel-rescue
  selector: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  fn: rescueBatch(address,address,address,(uint8,address,uint256,uint256)[],uint256,bytes)
  says: the signed rescue function is in the code
  for:
  - what
- id: own
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 30926001600160a01b03926125c1929190612699565b16146125d357
  says: ADDRESS is compared for equality with the masked value a helper returns; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 6082015282805260015afa1561272057
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: home
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 307f000000000000000000000000f4ad74f2bf4c8c9b1709c86893af664d3cd2da9e6001600160a01b03161461190957
  says: ADDRESS is compared with the code's own deployment address; equality jumps away
  for:
  - notes
- id: at-home
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 7f000000000000000000000000f4ad74f2bf4c8c9b1709c86893af664d3cd2da9e6001600160a01b0316963088900361049957
  says: 'in rescueERC20 (0xf7d972e4) ADDRESS is compared with the deployment address (DUP9); a difference jumps to 0x0499'
  for:
  - evidence-2
- id: sig-arg
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 8b612822565b612699565b160361043057
  says: 'in rescueERC20 the recovered signer (0x2822, 0x2699) is masked and compared (SUB) with a kept address; a difference jumps to 0x0430'
  for:
  - evidence-1
  - what
- id: sig-revert
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 5b638baa579f60e01b6101405152600461014051fd
  says: 'the code at 0x0430 reverts with InvalidSignature() (0x8baa579f)'
  for:
  - evidence-1
- id: caller-home
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 7f000000000000000000000000f4ad74f2bf4c8c9b1709c86893af664d3cd2da9e6001600160a01b0316330361049957
  says: 'the account entry 0x8d3cfe7e compares CALLER with the deployment address at 0x13de; a difference jumps to 0x0499'
  for:
  - evidence-2
- id: gate-revert
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 5b63c52de13760e01b6101405152600461014051fd
  says: 'the code at 0x0499 reverts with error 0xc52de137'
  for:
  - evidence-2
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed ops run only at home and need the account's own recovery (at-home, sig-arg, sig-revert); account entries need CALLER == home (caller-home); isValidSignature own-key (own)"
  claims: "651b36bc26aa1e2fca812c4e6cf2819f787bbad367e8a1d44541825da7460b0b"
related: []
---

## What happens

This account runs unverified signed-transfer logic through an EIP-7702 delegation, which keeps working. Its transfers, batches and rescues run only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e#code) runs a signed operation only when the signature recovers the account it acts for; the account's isValidSignature accepts only its own key.
- The [same code](https://etherscan.io/address/0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e#code) takes signed operations only at its own address, then calls the account, which accepts such calls only from that address.
- The [account](https://etherscan.io/address/0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc) delegates to this logic, has nonce 10 and holds 0.0000033 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e (no verified source), which also runs at its own deployment address (home). The signed entries (rescueERC20 0xf7d972e4, 0xd2fdef83, 0xaa672023, batchTransactions 0x9b05c733, rescueBatch 0x1adddae4) run only at home (ADDRESS == home at 0x267, 0x610, 0xb3f, 0xe10, 0x1de4, else revert 0x499), require the account argument to be delegated to home (0x2764), recover the signer through helpers 0x2822 and 0x2699 (ecrecover with all remaining gas at 0x2716) and require it to equal that account (e.g. 0xc1b, 0xf6c). They then call the account's entries 0x8d3cfe7e, 0x761b6666, 0x59177808, 0x36e71350 and 0x117d5b3f, which need CALLER == home (0x13dd, 0x1816, 0x19bf, 0x1b06, 0x2248). Only isValidSignature (0x2151, check 0x2579) runs at the account: it refuses home (0x257c, revert at 0x1909) and compares the recovered signer with ADDRESS (0x25ac-0x25c7). Home has no owner: all SLOADs are nonce mappings, the fee rate is a constant, and there is no DELEGATECALL. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 4 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e)
- the delegate 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan/Etherscan: no verified source for the account or the delegate
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Disassembly and a stack trace of rescueERC20: ADDRESS == home at 0x26a; the signer is compared with calldata word 0x04 (the account) at 0x36d; the CALL at 0x3f6 goes to that word.
- Copies: 4 accounts delegate to 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the signed entries run at the logic's own address and compare the signer with the account argument, and only isValidSignature reaches the check at 0x2579; checks for the home gate, the signer comparison and the account entry's CALLER gate; `copies` (4) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies 4 -> 4 (#3670).
