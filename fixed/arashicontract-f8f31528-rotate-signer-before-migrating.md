---
id: arashicontract-f8f31528-rotate-signer-before-migrating
format: 2
title: Arashi allowlist mint signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mint trusts one stored key the admin can replace. No signer is set and the allowlist mint
  is off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  name: ArashiContract
  code: verified
  code_url: https://etherscan.io/address/0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83#code
  copies: 1
  admin: '0xadaa06bda968e0b6c3fe5853895409a0b898ecb5'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setSignerAddress before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: contracts/lib/Signature.sol
  line: 19
  has: return ecrecover(messageHash, v, r, s);
  says: the allowance signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: contracts/ArashiContract.sol
  lines:
  - 68
  - 69
  has: Signature.verify(maxQuantity, msg.sender, signature) == signerAddress
  says: privateMint requires a set signer and a signature that recovers to it
  for:
  - evidence-1
  - justification
  - what
- id: premintguard
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: contracts/ArashiContract.sol
  line: 64
  has: require(isPreMint, "Whitelist mint is not open");
  says: privateMint first requires the allowlist mint flag
  for:
  - what
- id: setter
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: contracts/ArashiContract.sol
  lines:
  - 107
  - 109
  has: function setSignerAddress(address signer) external onlyRole(DEFAULT_ADMIN_ROLE){
  says: a holder of the default admin role replaces the signer
  for:
  - action
  - justification
  - what
- id: setpremint
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: contracts/ArashiContract.sol
  lines:
  - 124
  - 126
  has: function setPreMint(bool value) external onlyRole(DEFAULT_ADMIN_ROLE){
  says: the same role opens the allowlist mint
  for:
  - justification
  - what
- id: admin
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9c625bbdcde7d336006c106c716209a06c59a658'
  is: 'true'
  says: the deployer holds the default admin role at the block
  for:
  - action
  - justification
  - what
- id: ownernorole
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xadaa06bda968e0b6c3fe5853895409a0b898ecb5'
  is: 'false'
  says: the owner does not hold the default admin role
  for:
  - notes
- id: admincode
  code: '0x9c625bbdcde7d336006c106c716209a06c59a658'
  is: empty
  says: the role holder is an account without code
  for:
  - notes
- id: adminnonce
  nonce: '0x9c625bbdcde7d336006c106c716209a06c59a658'
  is: 6
  says: the role holder has sent transactions
  for:
  - notes
- id: signer
  storage: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  slot: 24
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the signer slot is zero: no signer is set'
  for:
  - justification
  - what
- id: slot23
  storage: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  slot: 23
  is: '0x000000000000000000000000adaa06bda968e0b6c3fe5853895409a0b898ecb5'
  says: slot 23 holds the owner, declared just before the signer
  for:
  - notes
- id: slot25
  storage: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  slot: 25
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: slot 25 holds publicPrice (0.01 ETH), declared just after the signer
  for:
  - notes
- id: premint
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: isPreMint()(bool)
  is: 'false'
  says: the allowlist mint is off
  for:
  - justification
  - what
- id: premintcall
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: privateMint(uint256,uint256,bytes)()
  args:
  - '1'
  - '1'
  - 0x
  reverts_with: Whitelist mint is not open
  says: privateMint reverts at the allowlist flag
  for:
  - what
- id: public
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: isPublic()(bool)
  is: 'true'
  says: the public mint flag is on
  for:
  - what
- id: paused
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: totalSupply()(uint256)
  is: '120'
  says: 120 of the 1,000 tokens are minted
  for:
  - what
- id: release
  source: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  line: 145
  has: function release(address payable account) public virtual {
  says: payees take the mint revenue out without a signature
  for:
  - whose
- id: payee0
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: payee(uint256)(address)
  args:
  - '0'
  is: '0xadaa06bda968e0b6c3fe5853895409a0b898ecb5'
  says: the first payee is the owner
  for:
  - whose
- id: payee1
  call: '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  fn: payee(uint256)(address)
  args:
  - '1'
  is: '0x71dd1f20af17b4ab8ed01b83d6d46f18ef11b944'
  says: the second payee
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83'
  is: 6000000000000000
  says: the contract holds 0.006 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8f31528, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Arashi NFT (verified): the allowlist mint checks signatures with plain ecrecover (no ERC-1271)
    against one stored signer. Dormant at the block: no signer set (slot 24 zero) and isPreMint false; the default
    admin role holder, a live account without code, can set a signer and reopen it. Public mint open; the 0.006
    ETH held is mint revenue released to payees without a signature. Re-rated from LOW to an INFORMATIONAL migration
    notice (PQ-17). Reader correction after the pre-filing check: added a check of the ETH balance. Author and refuter
    agree.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/compare (Signature.sol:19, ArashiContract.sol:68-69) settle the check; signer zero and isPreMint false state it dormant; a live role holder can reopen; ethbal reads 0.006 ETH."
  claims: "d28b9cdb0457f2d6f33de6c48005df01bb109babad01f1e7fcb28463b273195b"
related: []
---

## What happens

Arashi's allowlist mint accepts a buyer whose signature recovers to the stored signer key. A signer account that takes real code stops matching; an EIP-7702 delegation keeps working. The admin can set the key and open this mint; today no signer is set and it is off, while the public mint is open.

## Evidence

- [privateMint](https://etherscan.io/address/0xf8f31528198a4c556ff6dbdbf8957f74a1c34b83#code) recovers the allowance signature with ecrecover and requires it to equal the stored signer.

## Reviewer notes

### Mechanism

privateMint (ArashiContract.sol lines 57-73) requires isPreMint, a non-zero signerAddress, and that Signature.verify (lib/Signature.sol line 19, raw ecrecover of an eth_sign hash of buyer and max quantity) equals signerAddress. setSignerAddress (lines 107-109) and setPreMint (lines 124-126) need DEFAULT_ADMIN_ROLE, which the deployer 0x9c625b...a658 holds at the block (an EOA with nonce 6). owner() is 0xadaa...ecb5, which does not hold the role and has no function here that sets the signer. The signer slot (24, between owner at 23 and publicPrice at 25) reads zero; isPreMint is false, so privateMint reverts at its first guard. The contract's 0.006 ETH is mint revenue that its payees take out through release, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: Signature.verify calls ecrecover only (lib/Signature.sol line 19).
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover through Solidity's builtin, which forwards all gas.
- Ruled out: path closed for good: the role holder is an EOA with no code and nonce 6 at the block, so it can set a signer and reopen the allowlist mint.
- Ruled out: the owner as the key's controller: owner() does not hold DEFAULT_ADMIN_ROLE (ownernorole).
- Ruled out: the header's admin is the owner the tool read; the account that can set the signer is the default admin role holder 0x9c625b...a658 (admin, ownernorole), which no getter returns as an address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
