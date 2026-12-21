---
id: contract-9534807d-rotate-signer-before-migrating
format: 2
title: Claim contract's signing key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account moves to real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf#code
  proxy_of: '0x847156376e400e25a2443ad66670116db2630623'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3e2fdc5cf1b0ae47302d037b5c65206f517cf6c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with setSignAddress before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: implslot
  storage: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000847156376e400e25a2443ad66670116db2630623'
  says: the proxy runs the code at 0x8471...0623
  for:
  - notes
- id: signer
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  fn: signAddress()(address)
  is: '0x97eA4a55d448780c0C2c1A52De4F0e8654616C53'
  says: the stored signing key today
  for:
  - what
- id: cmpeth
  bytecode: '0x847156376e400e25a2443ad66670116db2630623'
  has: '0x6065549091506001600160a01b0316610d8b8285611513565b6001600160a01b031614'
  says: the ETH claim compares the recovered address with the key in slot 0x65
  for:
  - evidence-1
  - justification
  - what
- id: cmpjump
  bytecode: '0x847156376e400e25a2443ad66670116db2630623'
  has: '0x6065549091506001600160a01b0316610fa58285611513565b6001600160a01b031614'
  says: the token claim compares the recovered address with the key in slot 0x65
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x847156376e400e25a2443ad66670116db2630623'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - what
- id: streth
  bytecode: '0x847156376e400e25a2443ad66670116db2630623'
  has: '0x636c61696d4554483a20496e76616c6964205369676e6564204d657373616765'
  says: the code holds the ETH claim's signature error
  for:
  - what
- id: strjump
  bytecode: '0x847156376e400e25a2443ad66670116db2630623'
  has: '0x636c61696d4a554d503a20496e76616c6964205369676e6564204d6573736167'
  says: the code holds the token claim's signature error
  for:
  - what
- id: badeth
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  data: '0xd3e16740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'claimETH: Invalid Signed Message'
  says: an ETH claim signed by another key is refused
  for:
  - evidence-1
- id: badjump
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  data: '0xc93bbbc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'claimJUMP: Invalid Signed Message'
  says: a token claim signed by another key is refused
  for:
  - evidence-1
- id: owner
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  fn: owner()(address)
  is: '0x4B898CC109486908EeD13DFbdfC114966870Dced'
  says: the owner today
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x4b898cc109486908eed13dfbdfc114966870dced'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x4b898cc109486908eed13dfbdfc114966870dced'
  is: 94
  says: the owner has sent 94 transactions
  for:
  - notes
- id: rotate
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  data: '0x15137045000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4b898cc109486908eed13dfbdfc114966870dced'
  is: 0x
  says: the owner's call to setSignAddress succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotgate
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  data: '0x15137045000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignAddress refuses any account but the owner
  for:
  - evidence-3
  - justification
  - what
- id: signercode
  code: '0x97ea4a55d448780c0c2c1a52de4f0e8654616c53'
  is: empty
  says: the signing key's account has no code today
  for:
  - evidence-2
  - justification
- id: signernonce
  nonce: '0x97ea4a55d448780c0c2c1a52de4f0e8654616c53'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - evidence-2
- id: token
  call: '0x6f861c0d2303e011b380cf84093f0b5404679666'
  fn: symbol()(string)
  is: KVUP01
  says: the reward token is KVUP01
  for:
  - what
- id: rewardtok
  call: '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  fn: rewardToken()(address)
  is: '0x6F861c0D2303e011B380Cf84093f0B5404679666'
  says: the contract's reward token
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  is: 0
  says: the contract holds no ether
  for:
  - what
- id: tokbal
  call: '0x6f861c0d2303e011b380cf84093f0b5404679666'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9534807dfb9dd684016a1ae2221ed9cfcaf5aeaf'
  is: 0
  says: the contract holds no KVUP01
  for:
  - what
- id: no1271
  selector: '0x847156376e400e25a2443ad66670116db2630623'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - notes
- id: admincode
  code: '0x3e2fdc5cf1b0ae47302d037b5c65206f517cf6c7'
  is: empty
  says: the proxy admin is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9534807d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running unverified 0x84715637). PQ-17 INFORMATIONAL, a candidate (bytecode evidence):
    ETH and KVUP01 claims pay only when the signature recovers to the key in slot 0x65; the owner (keyless, 94 txs)
    can setSignAddress (passes at the block). Holds no ETH or KVUP01. The refuter disassembled the code and agrees;
    it notes two check labels are swapped, both compares exist, so the card holds.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "3871f738e390713b75f9375f18dc6137b9275e1f1efaaac505a3d1ba4e460bec"
related: []
---

## What happens

This contract pays ether or KVUP01 tokens on claims signed by its stored signing key. It compares the recovered signer with that key, so if the key's account takes real code every claim fails until the owner sets a new key; an EIP-7702 delegation keeps working. It holds no ether and no KVUP01 today.

## Evidence

- The [code that runs](https://etherscan.io/address/0x847156376e400e25a2443ad66670116db2630623#code) rejects a claim whose signature does not recover to the stored signing key.
- The [signing key's account](https://etherscan.io/address/0x97ea4a55d448780c0c2c1a52de4f0e8654616c53) holds no code today and has sent no transaction.
- The [owner's account](https://etherscan.io/address/0x4b898cc109486908eed13dfbdfc114966870dced) can replace the key with setSignAddress; any other account is refused.

## Reviewer notes

### Mechanism

The proxy forwards to unverified code at 0x8471...0623 (read from the disassembly, with a decompiler as a lead). claimETHByUserId (0xd3e16740) and claimJUMPByUserId (0xc93bbbc1) build a hash over the caller, the chain id, this address, the claim arguments and the caller's nonce, wrap it as an Ethereum signed message, and recover it with OpenZeppelin ECDSA (a STATICCALL to precompile 1 forwarding all gas). The result is compared with slot 0x65 (signAddress); a mismatch reverts with 'claimETH: Invalid Signed Message' or 'claimJUMP: ...'. On success the ETH claim sends ether to the caller and the JUMP claim transfers the reward token (KVUP01 at slot 0x6d). setSignAddress (0x15137045) is onlyOwner, refuses the zero address, and writes slot 0x65. At block 26,438,999 the signer is 0x97ea...6c53 (no code, nonce 0), the owner is 0x4b89...dced (no code, nonce 94), and the contract holds no ether and no KVUP01, so claims are dormant until someone funds it again. Under EIP-8151 ecrecover returns nothing for an account with real code, so claims would fail until the owner sets a new key; the owner's setSignAddress is a direct call, so rotation stays possible.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: A fixed gas amount at the recovery: the precompile call forwards all remaining gas (GAS; STATICCALL).
- Ruled out: A today-breaking or rated issue: the signature is checked in the same call that pays the claim, never stored for a later check.
- Ruled out: A direct path that does the same: the owner can withdraw ether to the team address and recover tokens, but no function pays a user's claim without the signature.
- Ruled out: A closed path: the contract holds no ether and no KVUP01, but anyone can fund it again and the owner and proxy admin (0x3e2f...c6f7, an account with no code and nonce 0) are presumed live, so the path is dormant, not closed.

### Questions

- Whether the contract holds tokens other than ether and KVUP01: no token list was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
