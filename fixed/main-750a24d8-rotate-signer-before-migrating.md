---
id: main-750a24d8-rotate-signer-before-migrating
format: 2
title: Presale signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting once the signer takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  name: Main
  project: teddy-bear-squad
  code: verified
  code_url: https://etherscan.io/address/0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner with a new key before moving the signer's account to real code; the owner and signer keys
  are one account.
evidence_level: source
checks:
- id: presale
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: contracts/Main.sol
  line: 162
  has: checkHash(_hash, _signature, _SIGNER)
  says: presalePurchase requires the signature to check against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: contracts/Main.sol
  line: 237
  has: return _hash.recover(signature) == _account;
  says: the signer is found by ECDSA recovery and compared with the stored account; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: contracts/Main.sol
  lines:
  - 267
  - 269
  has: function setSigner(address _address) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  fn: owner()(address)
  is: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  slot: 22
  is: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  says: slot 22, where the declaration order of Main puts _SIGNER, holds the owner's address
  for:
  - action
  - evidence-2
- id: eoa
  code: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: started
  call: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  fn: presaleStartTime()(uint256)
  is: 1643032800
  says: the presale start time, 24 January 2022, has passed
  for:
  - what
- id: supply-cap
  call: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  fn: PUBLIC_SUPPLY()(uint128)
  is: 6767
  says: the public supply cap is 6,767
  for:
  - what
- id: owners-len
  storage: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  slot: 2
  is: 6767
  says: the token owners array, slot 2 of the first inherited contract's declaration order, has length 6,767
  for:
  - what
- id: mint-cap
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: contracts/Main.sol
  line: 177
  has: _quantity + _owners.length <= PUBLIC_SUPPLY,
  says: a mint of any quantity above zero fails once the owners array has reached the cap
  for:
  - what
- id: raise
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: contracts/Main.sol
  lines:
  - 337
  - 339
  has: function setPublicSuppy(uint128 _limit) external onlyOwner {
  says: the owner can raise the cap
  for:
  - what
- id: team
  source: '0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8'
  file: /contracts/Main.sol
  line: 60
  has: // Teddy Bear Squad
  says: the contract's header names Teddy Bear Squad
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-750a24d8, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only: the card could note that the signature-free purchase() has been open since 25 January
    2022, so only the discounted presale path depends on the key'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Presale signer key must be rotated before its account takes real code. Presale buys need a signature
    from one stored signer key, which the owner can replace. If that account moves to real code, its signatures
    stop counting; an EIP-7702 delegation keeps working. The presale is at its cap of 6,767 tokens, so no buy goes
    through now; the owner can raise the cap. Call setSigner with a new key before moving the signer''s account
    to real code; the owner and signer keys INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 60 of Main.sol in the verified source, the header of the Main contract, reads \"// Teddy Bear Squad\"."
  claims: "19934c24d67328a657b2a781e2549373539f177549a8fd13efa3ba1f4fdaff66"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: teddy-bear-squad: Main.sol:60 reads \"// Teddy Bear Squad\"; all 14 checks and the header facts hold on the node"
  claims: "3cde20fb913ecc93aaee0e776560cc761daac6bcd4091def4ac6108b591ef052"
related: []
---

## What happens

Presale buys need a signature from one stored signer key, which the owner can replace. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is at its cap of 6,767 tokens, so no buy goes through now; the owner can raise the cap.

## Evidence

- [presalePurchase](https://etherscan.io/address/0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8#code) mints only for a signature that recovers to the stored signer; a failed recovery reverts.
- [setSigner](https://etherscan.io/address/0x750a24d8a496d98f2a8cabc68e7a4b08fa59beb8#code) lets the owner replace the key. The owner and the signer are one account, with no code.

## Reviewer notes

### Mechanism

presalePurchase (Main.sol, lines 155-173) calls checkHash(_hash, _signature, _SIGNER). checkHash (lines 228-238) requires the hash to equal keccak(this, msg.sender) under the Ethereum signed-message prefix, then returns _hash.recover(signature) == _account. OpenZeppelin recover reverts when ecrecover returns nothing, so a signer whose account has real code under EIP-8151 makes every presale buy revert. setSigner (lines 267-269, onlyOwner) replaces _SIGNER. At block 26,438,999 _SIGNER (storage slot 22) and owner() are the same account 0x4232..., an EOA with 449 transactions. paused() is false and presaleStartTime has passed, but _owners.length (slot 2) equals PUBLIC_SUPPLY, so _mint (line 177) rejects any quantity above zero until the owner raises PUBLIC_SUPPLY with setPublicSuppy (lines 337-339). The presale is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: checkHash (Main.sol lines 228-238) has no ERC-1271 branch and no code-size test.
- Ruled out: direct-path: a buyer's other route is purchase (line 130), open to anyone with no signature once one day after presaleStartTime has passed; at the cap it also reverts.
- Ruled out: key-state: _SIGNER is set (slot 22) and is the owner's EOA; the key is not unset and not a contract.
- Ruled out: path-closed: the owner can raise PUBLIC_SUPPLY (setPublicSuppy, lines 337-339), so the path is dormant, not closed for good.
- Ruled out: gas: no gas amount is fixed in the source; the recovery is Solidity's ecrecover through OpenZeppelin recover, and the scan found no constant-gas call.
- Ruled out: breaks-by-itself: nothing here fails under the change with nobody migrating; the scan holds no replay for this address.
- Ruled out: meta-transaction path: executeMetaTransaction (NativeMetaTransaction.sol lines 34-68, verify lines 90-106) recovers the user named in the call, a separate signed-shortcut issue; a reader may link its own card. It is not part of this card.
- Ruled out: use: 2 calls in the 90 days to the block, both setApprovalForAll (0xa22cb465), neither recovered a signature; the public table's 1,024 recoveries of 0x4232... (blocks 14,069,897 to 14,108,133) are the January 2022 presale and are not cited.
- Ruled out: value: the contract holds 0 ETH and no priced tokens at the block.
- Team: line 60 of Main.sol in the verified source, the header of the Main contract, reads "// Teddy Bear Squad".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
