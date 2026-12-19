---
id: contract-f408b519-7702-own-key-only
format: 2
title: Account's funds lock if it takes its paymaster logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3'
  is: delegation
  target: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3'
  is: 5
  says: 'the account''s transaction nonce is 5: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3'
  is: '17059851466516607'
  says: the account holds 0.0171 ETH
  for:
  - evidence-3
- id: sel
  selector: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the paymaster validation function is in the code
  for:
  - what
- id: own
  bytecode: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  has: 306001600160a01b0382160361042257
  says: ADDRESS is subtracted from the masked recovered signer; a non-zero result jumps away from the approval
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: withdraw
  selector: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  fn: withdrawTo(address,uint256)
  says: the deposit withdrawal function is in the code
  for:
  - evidence-2
- id: self
  bytecode: '0x76a47e74601c0ea7e43e18106d2d2551b38513d6'
  has: 3330146101a0575f5ffd
  says: the caller must equal ADDRESS, else the call reverts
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
  note: "tools/verify_card.py, another model, from --prepare: Checks own and rec show validatePaymasterUserOp approves only a recovery equal to ADDRESS; self and withdraw show withdrawal needs CALLER == ADDRESS; deleg, nonce and bal back the 0.0171 ETH."
  claims: "c7793e23625563b11d9352b8eaa831742414eaa4e9d38e691d53d5221813ed05"
related: []
---

## What happens

This account runs unverified paymaster logic through an EIP-7702 delegation, which keeps working. It sponsors gas only for a signature recovering the account itself; only the account withdraws its deposit. As real code its key would recover nothing and it could not send: its funds lock.

## Evidence

- The [logic's code](https://etherscan.io/address/0x76a47e74601c0ea7e43e18106d2d2551b38513d6#code) approves a sponsored operation only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x76a47e74601c0ea7e43e18106d2d2551b38513d6#code) lets only the account itself call its deposit withdrawal.
- The [account](https://etherscan.io/address/0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3) delegates to this logic, has nonce 5 and holds 0.0171 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x76a47e74601c0ea7e43e18106d2d2551b38513d6 (no verified source). validatePaymasterUserOp (0x52b7512c, EntryPoint v0.7 layout) recovers a paymaster signature with the ecrecover precompile, passing all remaining gas (0x3b5), and fails unless the signer equals ADDRESS (0x3e0-0x3ef). withdrawTo (0x205c2878) runs only when CALLER equals ADDRESS (0x196-0x19f); postOp reverts. The logic only sponsors gas from the account's own EntryPoint deposit. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x76a47e74601c0ea7e43e18106d2d2551b38513d6)
- the delegate 0x76a47e74601c0ea7e43e18106d2d2551b38513d6 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf408b5197bf9abee2ebd7ffbc6d00d80c68a97e3: not verified
- Sourcify/Blockscout/Routescan for 0x76a47e74601c0ea7e43e18106d2d2551b38513d6: not verified
- value at block 26,650,000: 0.02 ETH + 0 priced tokens = $24
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0x3b5), the comparison with ADDRESS (0x3e0-0x3ef) and the withdrawTo caller gate (0x196).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
