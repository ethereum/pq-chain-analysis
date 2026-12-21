---
id: contract-79a98a9f-7702-own-key-only
format: 2
title: BatchCallAndSponsor account loses its batches if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x79a98a9f41051e119cad1b9ffefe523cd0be65f0"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8#code
  proxy_of:
  copies: 1
  family:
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
evidence_level: source
checks:
- id: deleg
  code: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: delegation
  target: '0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: 6976
  says: 'the account''s transaction nonce is 6976: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: '26804427247000'
  says: the account holds 0.000027 ETH
  for:
  - evidence-3
- id: name
  source: '0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8'
  file: project/contracts/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8'
  file: project/contracts/BatchCallAndSponsor.sol
  lines:
  - 59
  - 60
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8'
  file: project/contracts/BatchCallAndSponsor.sol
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
  - '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: '56091'
  says: the account holds 0.056091 USDT
  for:
  - evidence-3
- id: bal-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: '1'
  says: the account holds 0.000000000000000001 stETH
  for:
  - evidence-3
- id: batch-nonce
  call: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  fn: nonce()(uint256)
  is: '1'
  says: the account batch nonce is 1 at the block
  for:
  - notes
- id: bad-sig
  call: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: a signed batch with a signature from another key reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: the unsigned batch from an outside sender reverts Invalid authority
  for:
  - action
  - evidence-2
  - what
- id: self-run
  call: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x79a98a9f41051e119cad1b9ffefe523cd0be65f0'
  is: '0x'
  says: the unsigned batch succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28d67-cb5d-747c-85ec-d07e05ec2967, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified BatchCallAndSponsor requires a recovery equal to address(this) for signed batches and msg.sender == address(this) for unsigned batches; calls and token balances at the block match; no stored key or ERC-1271 path exists."
  claims: "cd31f6e80ddcc07c6d014f28dc4692a21da196a260577829283ab74a45fb6b22"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8?tab=contract) runs a signed batch only when the signature recovers the account itself.
- The [same code](https://eth.blockscout.com/address/0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8?tab=contract) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x79a98a9f41051e119cad1b9ffefe523cd0be65f0) delegates to this logic, has nonce 6976 and holds 0.000027 ETH, 0.056091 USDT and 0.000000000000000001 stETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8 (verified on Blockscout, not on Etherscan). execute(calls, signature) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) runs a batch only when msg.sender is the account itself (line 72). The only state is the nonce (1 at the block); there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8)
- the delegate 0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x79a98a9f41051e119cad1b9ffefe523cd0be65f0: not verified
- Sourcify/Blockscout/Routescan for 0x3b5e84e72d8f3a87beadd06ed196c8c5dcd553b8: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source; Sourcify/Blockscout/Routescan: verified as BatchCallAndSponsor, project/contracts/BatchCallAndSponsor.sol.
- Ruled out: another key, owner or module: the only state is the nonce, and the signed path compares the recovered address with address(this) (lines 59-60).
- The account holds 0.000027 ETH, 0.056091 USDT and 0.000000000000000001 stETH at the block; the batch nonce is 1; a signed batch with another key's signature reverts Invalid signature; the unsigned batch reverts Invalid authority from an outside sender and succeeds from the account itself.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the verified source, token balances and calls at the block: every path to CALL or SSTORE needs a signature recovering the account or the account's own call; no stored key or ERC-1271; as real code the account recovers nothing and cannot send, which settles the replay question.
