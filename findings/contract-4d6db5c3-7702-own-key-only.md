---
id: contract-4d6db5c3-7702-own-key-only
format: 2
title: Account's own-key-only token logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9#code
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
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  is: delegation
  target: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  says: the account's code is an EIP-7702 delegation to unverified token transfer logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  is: 82
  says: 'the account''s transaction nonce is 82: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  is: '12439142520000'
  says: the account holds 0.0000124 ETH
  for:
  - evidence-3
- id: sel-signed
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: transferToken(address,address,uint256,bytes)
  says: the logic has a signed token transfer
  for:
  - what
- id: sel-batch
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: batchTransferTokens((address,address,uint256)[],bytes)
  says: the logic has a signed batch token transfer
  for:
  - what
- id: own
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461057c576040517f08c379a0
  says: ADDRESS is compared (EQ) with a returned address; otherwise the call reverts with an error string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-batch
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610d45576040517f08c379a0
  says: a second such comparison of ADDRESS with a returned address reverts with an error string when it fails
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461026357
  says: ADDRESS is compared (EQ) with CALLER, and the code continues only when they match
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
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
- id: sel-token-u
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: transferToken(address,address,uint256)
  says: the logic has the unsigned token transfer entry
  for:
  - what
- id: sel-batch-u
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: batchTransferTokens((address,address,uint256)[])
  says: the logic has the unsigned batch transfer entry
  for:
  - what
- id: sel-verify
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: verifySignature(address,address,uint256,bytes,address)
  says: the logic has the verifySignature view
  for:
  - notes
- id: sel-verify-batch
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: verifyBatchSignature((address,address,uint256)[],bytes,address)
  says: the logic has the verifyBatchSignature view
  for:
  - notes
- id: sel-recover
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: recoverSigner(bytes32,bytes)
  says: the logic has the recoverSigner view
  for:
  - notes
- id: sel-msg
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: getMessageHash(address,address,uint256)
  says: the logic has the getMessageHash view
  for:
  - notes
- id: sel-batch-msg
  selector: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  fn: getBatchMessageHash((address,address,uint256)[])
  says: the logic has the getBatchMessageHash view
  for:
  - notes
- id: self-token
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: '5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610ac457'
  says: the unsigned token transfer compares CALLER with ADDRESS, else reverts with a reason
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: '6020604051602081039080840390855afa15'
  says: the signed paths recover the signer through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: call-token
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: '63a9059cbb'
  says: the transfer paths call the ERC-20 transfer selector 0xa9059cbb
  for:
  - notes
  - what
- id: call-sites
  bytecode: '0xbea003d136b59c0fd742c54de8bb5419b218b786'
  has: '6020604051808303815f875af115'
  says: the transfer paths CALL the token and require success (pc 0x02f2, 0x060b, 0x0b0c, 0x0d8d)
  for:
  - notes
  - what
- id: bad-sig-token
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0xf9c028ec000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: a signed token transfer with another key's signature reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig-batch
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0x264c77d80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid signature
  says: a signed batch transfer with another key's signature reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call-token
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0xf5537ede000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: the unsigned token transfer from an outside sender reverts Invalid authority
  for:
  - action
  - evidence-2
  - what
- id: self-call-batch
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0x0b6def1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: the unsigned batch transfer from an outside sender reverts Invalid authority
  for:
  - action
  - evidence-2
  - what
- id: self-run-token
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0xf5537ede000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  is: '0x'
  says: the unsigned token transfer succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: self-run-batch
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0x0b6def1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  is: '0x'
  says: the unsigned batch transfer succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: self-direct-token
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0xf9c028ec000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  reverts_with: Use direct execution
  says: the signed token transfer refuses a call from the account itself
  for:
  - notes
- id: self-direct-batch
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0x264c77d80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  reverts_with: Use direct execution
  says: the signed batch transfer refuses a call from the account itself
  for:
  - notes
- id: verify-call
  call: '0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9'
  data: '0x46fa47a0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: verifySignature returns false when the recovered signer is not the expected address
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The bytecode's only CALLs are token transfers after a recovery equal to ADDRESS or CALLER == ADDRESS; signed transfers refuse self-calls, unsigned refuse outside callers; views move nothing; no stored key or ERC-1271 path exists."
  claims: "0ad2c26802f74a0e553895f6fd85e451ddd40d39b25f33cf29946bc762c992f3"
related: []
---

## What happens

This account delegates to token transfer logic that moves its tokens on a signature only when it recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds 0.0000124 ETH.

## Evidence

- The [logic](https://etherscan.io/address/0xbea003d136b59c0fd742c54de8bb5419b218b786#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its unsigned transfers run only when the [account](https://etherscan.io/address/0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9) calls itself.
- The [account](https://etherscan.io/address/0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9) delegates to this logic, has nonce 82 and holds 0.0000124 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xbea003d1 (unverified, 6,891 bytes). transferToken(address,address,uint256,bytes) and batchTransferTokens(...,bytes) revert 'Use direct execution' when CALLER == ADDRESS (pc 0x03fb, 0x0bc2); otherwise they hash the transfer with the eth-signed prefix, recover the signer and require it to equal ADDRESS (EQ at pc 0x053d, 0x0d06), else 'Invalid signature'. The unsigned transferToken(address,address,uint256) and batchTransferTokens(...) require CALLER == ADDRESS (pc 0x01f6, 0x0a57), else 'Invalid authority'. verifySignature and verifyBatchSignature take the expected signer as an argument and are views. No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xbea003d136b59c0fd742c54de8bb5419b218b786)
- the delegate 0xbea003d136b59c0fd742c54de8bb5419b218b786 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x4d6db5c3ac4994ac43be7a80e380f3d8c45a4ac9: not verified
- Sourcify/Blockscout/Routescan for 0xbea003d136b59c0fd742c54de8bb5419b218b786: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly and text constants of the delegate's runtime code at block 26,650,000; selectors: recoverSigner, getMessageHash, getBatchMessageHash, transferToken (two), batchTransferTokens (two), verifySignature, verifyBatchSignature.
- Ruled out: the verify views as another signer: they move nothing.
- The two signed transfers revert Invalid signature with another key's signature and Use direct execution from the account itself; the two unsigned transfers revert Invalid authority from an outside sender and succeed from the account itself; verifySignature returns false for a signer other than its expected address; the only CALL sites are the four token transfers after those gates.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the bytecode and calls at the block: the only CALLs are the four token transfers after a signature recovering ADDRESS or the account's own call; the five view selectors make no state change and move no value; no stored key or ERC-1271; as real code the account recovers nothing and cannot send, which settles the replay question.
