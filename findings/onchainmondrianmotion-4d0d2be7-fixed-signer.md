---
id: onchainmondrianmotion-4d0d2be7-fixed-signer
format: 2
title: Presale mint refuses its fixed signer key once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; no function replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  name: OnChainMondrianMotion
  code: verified
  code_url: https://etherscan.io/address/0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27792e7d87a5f05334b52c0584ad8497852aef8b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep presale off with preSaleState(false) once the signer's account takes real code; minting then needs
  no signature.
evidence_level: source
checks:
- id: key-decl
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  line: 1033
  has: address public publicKey = 0xB0F8f33DE6F715aACbFB56D3fe0570EbddcEf776;
  says: the signer key is set at its declaration
  for:
  - evidence-1
  - justification
  - what
- id: key-now
  call: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  fn: publicKey()(address)
  is: '0xB0F8f33DE6F715aACbFB56D3fe0570EbddcEf776'
  says: the stored signer at the block is still the declared key
  for:
  - justification
  - what
- id: presale-branch
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  lines:
  - 1064
  - 1078
  has: require(verify(publicKey, combinedData, _sig), "Invalid signature");
  says: during presale, mint requires the voucher to verify against publicKey
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  line: 1070
  has: string memory stringWallet = Strings.toHexString(uint256(uint160(msg.sender)), 20);
  says: the signed text names the caller, so the minter sends the checking call
  for:
  - what
- id: verify
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  lines:
  - 1184
  - 1188
  has: return recover(ethSignedMessageHash, _sig) == _signer;
  says: verify compares the recovered address with the key directly, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  line: 1204
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
- id: presale-setter
  source: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  file: contracts/onchaintest.sol
  lines:
  - 1158
  - 1160
  has: function preSaleState(bool _state) public onlyOwner {
  says: the owner turns presale on or off
  for:
  - action
  - what
- id: presale-off
  call: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  fn: preSale()(bool)
  is: 'false'
  says: presale is off at the block
  for:
  - action
  - what
- id: owner-live
  nonce: '0x27792e7d87a5f05334b52c0584ad8497852aef8b'
  min: 456
  says: the owner is an account that has sent 456 transactions
  for:
  - action
  - what
- id: signer-eoa
  code: '0xb0f8f33de6f715aacbfb56d3fe0570ebddcef776'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: owner
  call: '0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6'
  fn: owner()(address)
  is: '0x27792E7d87a5f05334B52C0584Ad8497852aEf8B'
  says: the owner at the block is 0x27792e7d...
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d0d2be7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OnChainMondrianMotion: during presale, mint checks an ECDSA voucher against publicKey, set at its
    declaration with no writer (plain ecrecover, no ERC-1271); minters send the call. Presale is off at the block
    and the live owner controls the switch; with presale off anyone mints free without a signature. PQ-17 INFORMATIONAL
    with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. OnChainMondrianMotion: during presale, mint checks an ECDSA voucher against publicKey, set at its declaration with no writer (plain ecrecover, no ERC-1271); minters send the call. Presale is off at the block and the live owner controls the switch; with presale off anyone mints free without a signature. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections."
  claims: "da9815344d1296ec26537646282cb0d8dd8d2530226882ba41178362b7ffe38f"
related: []
---

## What happens

This NFT's presale mint takes a voucher that one key, fixed at deployment, signs with ECDSA. Minters send the voucher and cannot make that key vouch, so a key that takes real code fails them; an EIP-7702 delegation keeps working. Presale is off now and the owner can switch it.

## Evidence

- [mint](https://etherscan.io/address/0x4d0d2be7d9e6a2abeb631fa2dbcb7d77154b58a6#code) requires, during presale, that ecrecover of the voucher equal publicKey, set at its declaration.

## Reviewer notes

### Mechanism

mint (lines 1060-1127) runs the signed branch only while preSale is true (line 1064): it builds a string of msg.sender, this address and _allocation (lines 1066-1073), and requires verify(publicKey, combinedData, _sig) (line 1078). verify (lines 1184-1188) hashes it with the Ethereum signed-message prefix and compares ecrecover (line 1204) with publicKey. publicKey is set at its declaration (line 1033) to 0xB0F8f33D...; no function writes it. Since msg.sender is in the signed text, the minter is the sender of the checking call, and only the signer's own code could vouch. The owner's preSaleState (lines 1158-1160) turns presale off; mint then needs no signature, and cost and preSaleCost are 0 at the block. preSale is false at the block, paused is false, 85 of 10,000 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature; the recovered address is compared directly (lines 1184-1188).
- Ruled out: a setter for publicKey: the name appears only at its declaration (line 1033) and in mint (line 1078); the owner functions (lines 1142-1182) write other variables.
- Ruled out: path closed for good: preSale is false at the block, but the owner (a plain account with 456 transactions) can set it back with preSaleState.
- Ruled out: the signer already with real code: its account has no code and has sent no transaction at the block, so it is presumed live.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no delegatecall to an implementation; the contract is not upgradeable.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
