---
id: contract-c5d5cc65-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signing account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing account takes real code; the owner can then replace it with setSigningAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  code: bytecode
  code_url: https://etherscan.io/address/0xc5d5cc65adfc358424071080e09e6547dcb1e887#code
  proxy_of: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  copies: 1
  upgradeable: 'yes'
  admin: '0x383cc16670bc93fd97b4886fcbf613b014d9d777'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signing address with setSigningAddress before the signing account takes real code; an EIP-7702
  delegation still works.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  fn: signingAddress()(address)
  is: '0xfdFcD01c0E02Dc443BaDAc5E4A8C97DEa940e228'
  says: the stored signing address at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: slot97
  storage: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  slot: '0x97'
  is: '0x000000000000000000000000fdfcd01c0e02dc443badac5e4a8c97dea940e228'
  says: storage slot 0x97 holds the signing address
  for:
  - evidence-1
  - what
- id: owner
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  fn: owner()(address)
  is: '0xEe5f22D001154114585e528C2b091e6BaF94A362'
  says: the owner that can call setSigningAddress
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: paused
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: version
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  fn: contractVersion()(string)
  is: v.distributor.1.2
  says: the contract's version string is v.distributor.1.2
  for:
  - what
- id: impl-slot
  storage: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000073a910cd0582491e84e5c2d46188fbe03bf8ac39'
  says: the proxy delegates to implementation 0x73a910cd0582491e84e5c2d46188fbe03bf8ac39
  for:
  - evidence-1
- id: ecdsa
  bytecode: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  has: '0x60019060a0016020604051602081039080840390855afa15'
  says: each signature is recovered with the ecrecover precompile on 160 bytes
  for:
  - evidence-1
  - justification
  - what
- id: cmp97
  bytecode: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  has: '0x6097546001600160a01b03908116911614'
  says: the recovered address is compared with slot 0x97
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  bytecode: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  has: '0x45434453413a20696e76616c6964207369676e6174757265'
  says: 'a failed or empty recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: claim-sel
  selector: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  fn: claimReward(bytes,bytes32,bytes)
  says: the implementation exposes claimReward(bytes,bytes32,bytes)
  for:
  - what
- id: verify-sel
  selector: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  fn: isValidDataSignature(bytes,bytes32,bytes)
  says: the implementation exposes isValidDataSignature(bytes,bytes32,bytes)
  for:
  - what
- id: set-sel
  selector: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  fn: setSigningAddress(address)
  says: the implementation exposes setSigningAddress(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  bytecode: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  has: '0x609780546001600160a01b0319166001600160a01b0392909216919091179055'
  says: setSigningAddress writes the address into slot 0x97
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  selector: '0x73a910cd0582491e84e5c2d46188fbe03bf8ac39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature entry point
  for:
  - notes
- id: nonowner
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x31beb6050000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigningAddress reverts for a caller other than the owner
  for:
  - action
  - evidence-2
  - what
- id: owner-set
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x31beb6050000000000000000000000000000000000000000000000000000000000000001'
  from: '0xEe5f22D001154114585e528C2b091e6BaF94A362'
  is: 0x
  says: the owner's setSigningAddress call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: valid-sig
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x7936cbcf0000000000000000000000000000000000000000000000000000000000000060c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4442283dcf2d01bf9a268fc530d99ba60a0be722d634d084b992129581b71286533d26b8f9e9e38c08955a894e3a874b1f92113654c14a1bc1f991656868b851b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xc5d5cc65adfc358424071080e09e6547dcb1e887':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with slot 0x97 set to a test key, its signature over the data hash returns true
  for:
  - what
- id: real-sig
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x7936cbcf0000000000000000000000000000000000000000000000000000000000000060c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4442283dcf2d01bf9a268fc530d99ba60a0be722d634d084b992129581b71286533d26b8f9e9e38c08955a894e3a874b1f92113654c14a1bc1f991656868b851b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature returns false against the stored signing address
  for:
  - what
- id: invalid-data
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x7936cbcf00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4442283dcf2d01bf9a268fc530d99ba60a0be722d634d084b992129581b71286533d26b8f9e9e38c08955a894e3a874b1f92113654c14a1bc1f991656868b851b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_DATA
  says: a data hash other than keccak256 of the data is rejected
  for:
  - notes
- id: bad-sig
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x7936cbcf0000000000000000000000000000000000000000000000000000000000000060c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that does not recover to an address is rejected
  for:
  - notes
- id: init-locked
  call: '0xc5d5cc65adfc358424071080e09e6547dcb1e887'
  data: '0x182330e80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'initializeValidator reverts: the contract is already initialized'
  for:
  - evidence-3
- id: ref8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c5d5cc65, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0xc5d5cc65adfc358424071080e09e6547dcb1e887''s claimReward checks
    signatures with ecrecover against slot 0x97 (signing address 0xfdFc…e228, no code at the block); setSigningAddress
    is onlyOwner and the live owner 0xEe5f… can call it. The implementation 0x73a9… is unverified, so the card rests
    on bytecode and stays a candidate. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: claimReward recovers with ecrecover against slot 0x97 (signingAddress 0xfdFc\u2026e228), paused() false, and onlyOwner setSigningAddress (0x31beb605) writes that slot."
  claims: "d59dba77f2fb43132e93f320a3edfa3ad30eecad837607b79097dc13b9c6db0d"
related: []
---

## What happens

This distributor accepts claims signed with ECDSA by its stored signing address and is not paused. The owner can replace that address with setSigningAddress. If the signing account takes real code, its signatures stop recovering and claims fail until replaced; an EIP-7702 delegation still works.

## Evidence

- The [implementation](https://etherscan.io/address/0x73a910cd0582491e84e5c2d46188fbe03bf8ac39#code) recovers each signature with the ECDSA precompile and compares it with its stored signing address.
- The [owner](https://etherscan.io/address/0xEe5f22D001154114585e528C2b091e6BaF94A362) can replace it with setSigningAddress; a call from any other address reverts.
- The [contract](https://etherscan.io/address/0xc5d5cc65adfc358424071080e09e6547dcb1e887#code) is not paused at the block; its signing address and owner are set.

## Reviewer notes

### Mechanism

The proxy 0xc5d5cc65adfc358424071080e09e6547dcb1e887 delegates through the EIP-1967 slot to implementation 0x73a910cd0582491e84e5c2d46188fbe03bf8ac39 (not used on its own; its proxy runs it: 0xc5d5cc65adfc358424071080e09e6547dcb1e887). claimReward(bytes,bytes32,bytes) (selector 0x58d33846) and isValidDataSignature(bytes,bytes32,bytes) (0x7936cbcf) call the validator at 0x2afe: it checks slot 0x97 (signingAddress), requires the second argument to equal keccak256(data) (INVALID_DATA), builds the EIP-712 digest keccak256(0x1901 || domainSeparator in slot 0x98 || keccak256(abi.encode(TYPE_HASH, dataHash))), recovers with OZ ECDSA (STATICCALL to 0x01 on 160 bytes; reverts 'ECDSA: invalid signature' when the recovery returns address(0)), and compares the recovered address with slot 0x97. claimReward reverts INVALID_SIGNATURE when that comparison fails, then decodes data and pays the reward token (slot 0xde, USDC). setSigningAddress(address) (0x31beb605) is onlyOwner and writes slot 0x97. The owner (slot 0x33) is 0xEe5f22D001154114585e528C2b091e6BaF94A362 (EOA); the EIP-1967 admin 0x383cc16670bc93fd97b4886fcbf613b014d9d777 is a ProxyAdmin whose owner is the same EOA. Under EIP-8151, ecrecover returns empty for a signer account with real code, so ECDSA.recover reverts and claimReward fails until the owner replaces the signing address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the implementation has no isValidSignature selector and the validator only calls ECDSA.recover (one STATICCALL to 0x01).
- Ruled out: No fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so the price rise to up to 6,100 gas does not break it.
- Ruled out: The proxy is set up at the block: storage slot 0 holds 1, owner is 0xEe5f22D001154114585e528C2b091e6BaF94A362, signingAddress is 0xfdFcD01c0E02Dc443BaDAc5E4A8C97DEa940e228, authorizedOperator is 0xE51C8fb878DA9f164DAFBf9F635d7DCB2C37B9b6; initializeValidator reverts 'Initializable: contract is already initialized'.
- Ruled out: The signed path is not paused at the block (paused() returns false).
- Ruled out: A forged or empty signature cannot pass: ECDSA.recover reverts with 'ECDSA: invalid signature' when the precompile returns no address, and the recovered address is compared with the stored signing address.
- Ruled out: distributePrizes (0x762c709d) requires msg.sender to equal authorizedOperator (slot 0xcb), a direct caller check, not an ECDSA recovery; EIP-8151 does not change it.
- Ruled out: The implementation 0x73a910cd0582491e84e5c2d46188fbe03bf8ac39 is not used on its own; its proxy runs it: 0xc5d5cc65adfc358424071080e09e6547dcb1e887.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
