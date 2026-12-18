---
id: eternalvikingssacrificer-77b0f09b-rotate-signer-before-migrating
format: 2
title: Signed sacrifice mints stop for users if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks at activation; if the signer's account takes real code, mints fail until the owner
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  name: EternalVikingsSacrificer
  code: verified
  code_url: https://etherscan.io/address/0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7#code
  proxy_of: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  copies: 2
  family: 31740794169db7a9d1761e999759d184
  upgradeable: 'yes'
  admin: '0x478fcbabad2e9ebf10182ec34455b696ed8ccd42'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the authorized signer with setAuthorizedSigner before the signer's account takes real code; an EIP-7702
  delegation still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  line: 279
  has: return ecrecover(message, v, r, s);
  says: the contract recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  lines:
  - 290
  - 291
  has: require(recoverSigner(message, signature) == authorizedSigner
  says: the recovered address must equal the stored authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: uses
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  line: 157
  has: verifySignature(msg.sender, collection, assetId, expiration, signature);
  says: sacrificeNew checks the signature before moving the NFT and minting
  for:
  - what
- id: mint
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  line: 173
  has: EVNFT.mint(msg.sender, 1);
  says: sacrificeNew mints one Viking NFT to the caller
  for:
  - what
- id: supply-guard
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  line: 155
  has: require(EVNFT.totalSupply() < evMaxSupply, "No more supply left");
  says: sacrificeNew requires the Viking NFT supply to be below the cap
  for:
  - what
- id: setter
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  lines:
  - 356
  - 358
  has: function setAuthorizedSigner(address signer) external onlyOwner
  says: only the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-max
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  lines:
  - 322
  - 324
  has: function setEVMaxSupply(uint256 maxSupply) external onlyOwner
  says: only the owner can change the supply cap
  for:
  - evidence-3
  - what
- id: set-ev
  source: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  file: contracts/app/EternalVikingsSacrificer.sol
  lines:
  - 294
  - 296
  has: function setEV(address ev) external onlyOwner
  says: only the owner can point EVNFT at another contract
  for:
  - notes
- id: signer
  call: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  fn: authorizedSigner()(address)
  is: '0x1ff320ea993174db994a37d0f71ff6549ec7a0d2'
  says: the authorized signer the contract stores at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x1ff320ea993174db994a37d0f71ff6549ec7a0d2'
  is: empty
  says: the signer account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x1ff320ea993174db994a37d0f71ff6549ec7a0d2'
  min: 1
  says: the signer account has sent transactions
  for:
  - notes
- id: owner
  call: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  fn: owner()(address)
  is: '0x0ac6532b457044ada87c1badb7a60dd20f830feb'
  says: the owner that can call the setters at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x0ac6532b457044ada87c1badb7a60dd20f830feb'
  is: empty
  says: the owner account holds no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0x0ac6532b457044ada87c1badb7a60dd20f830feb'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
  - what
- id: eve-nft
  call: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  fn: EVNFT()(address)
  is: '0x58f132fc962c99e46959b78f0721dcdb2b64bda4'
  says: the Viking NFT contract the sacrificer reads
  for:
  - evidence-3
- id: total-supply
  call: '0x58f132fc962c99e46959b78f0721dcdb2b64bda4'
  fn: totalSupply()(uint256)
  is: 1501
  says: the Viking NFT total supply at the block is 1,501
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  fn: evMaxSupply()(uint256)
  is: 1254
  says: the sacrificer's supply cap at the block is 1,254
  for:
  - evidence-3
  - what
- id: capped
  call: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  fn: sacrificeNew(address,uint256,uint256,bytes,bool,bool)
  args:
  - '0x483273f689dcf43e72068915a61ceea66a2c7349'
  - 1
  - 2000000000
  - 0x
  - false
  - false
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: No more supply left
  says: a sacrifice call reverts at the block because the supply is over the cap
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: impl-slot
  storage: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7'
  says: the proxy's implementation slot points at the sacrificer implementation
  for:
  - notes
- id: proxy-code
  code: '0x77b0f09b9f4093526b5b801502446b4afc39b1e5'
  is: contract
  bytes: 2004
  says: the address is a contract of 2,004 bytes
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
- who: r-77b0f09b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the sacrificer 0x77b0f09b9f4093526b5b801502446b4afc39b1e5 runs 0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7,
    whose verifySignature compares ecrecover with the stored authorizedSigner (EternalVikingsSacrificer.sol 290);
    setAuthorizedSigner is onlyOwner and the owner 0x0ac6532b457044ada87c1badb7a60dd20f830feb (no code, nonce 86)
    can call it. The path is not active at the block: the Viking NFT total supply is 1,501 against the sacrificer''s
    cap of 1,254, so sacrificeNew reverts, and only the owner''s setEVMaxSupply can reopen it. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifySignature compares ecrecover to stored authorizedSigner (EternalVikingsSacrificer.sol:290), setAuthorizedSigner onlyOwner (:356), signer EOA, cap 1,254 < supply 1,501."
  claims: "ae9c6e0084869424b25e8950c629f2f198ad80189bbbdd77933fd6b82cae7468"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: verifySignature compares ecrecover to stored authorizedSigner (EternalVikingsSacrificer.sol:290), setAuthorizedSigner onlyOwner (:356), signer EOA, cap 1,254 < supply 1,501."
  claims: "ae9c6e0084869424b25e8950c629f2f198ad80189bbbdd77933fd6b82cae7468"
related: []
---

## What happens

Users sacrifice an NFT for a Viking with the stored signer's ECDSA signature. The signed path is not active at the block: supply is over the cap; the owner can reopen it with setEVMaxSupply. If the signer's account takes real code, signed sacrifices fail until the owner calls setAuthorizedSigner.

## Evidence

- [The verified source](https://etherscan.io/address/0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7#code) recovers the signature with ecrecover and requires it to equal the stored authorized signer.
- [The sacrificer](https://etherscan.io/address/0x77b0f09b9f4093526b5b801502446b4afc39b1e5#code) stores that signer; only the owner can replace it with setAuthorizedSigner.
- [The Viking NFT](https://etherscan.io/address/0x58F132fC962c99E46959B78F0721DCdb2B64bDA4#code) has a total supply of 1,501, above the sacrificer's cap of 1,254, so sacrificeNew reverts; the owner can raise the cap with setEVMaxSupply.

## Reviewer notes

### Mechanism

Proxy 0x77b0f09b9f4093526b5b801502446b4afc39b1e5 delegates to implementation 0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7. sacrificeNew(collection, assetId, expiration, signature, stake, isERC1155) checks the wallet limit and EVNFT.totalSupply() < evMaxSupply, calls verifySignature(msg.sender, collection, assetId, expiration, signature), moves the caller's NFT to EVSacrificeReceiver and mints one EVNFT. verifySignature hashes (user, collection, tokenId, expiration) with toEthSignedMessageHash and requires recoverSigner(message, signature) == authorizedSigner; recoverSigner splits the 65-byte signature and calls ecrecover directly, forwarding all gas. authorizedSigner is written only by setAuthorizedSigner (onlyOwner). At block 26,438,999 the owner and the signer are EOAs (nonces 86 and 2), EVNFT() is 0x58F132fC962c99E46959B78F0721DCdb2B64bDA4 with totalSupply() 1,501 and evMaxSupply() 1,254, so sacrificeNew reverts 'No more supply left' before verifySignature; setEVMaxSupply and setEV (both onlyOwner) can raise the cap or repoint EVNFT. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so once the signer's account takes real code the comparison fails until the owner calls setAuthorizedSigner. signatureTester is a view with the same check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: verifySignature only compares ecrecover's result with authorizedSigner, and the implementation has no isValidSignature selector.
- Ruled out: A fixed-gas recovery: recoverSigner calls ecrecover with all remaining gas, so the higher recovery cost alone does not break the call.
- Ruled out: A signature checked again after others relied on it: the user submits the signature in the same sacrificeNew call that uses it; nothing checks it later.
- Ruled out: Unused implementation code: this is a proxy whose implementation slot points at 0xd09a58cfe2a0a69ddb64ac157de525908b1dc4c7, with owner and signer set at the block.
- Ruled out: The signed path closed for good: it is capped at the block, but the owner can raise evMaxSupply with setEVMaxSupply or repoint EVNFT with setEV.
- Ruled out: A lost user signature: the recovered address is the contract's stored operator signer, not the caller; users call sacrificeNew directly.
- Ruled out: Copies: the row records 2 addresses running this code; the dossier lists no other, and this card covers this address alone.
- Ruled out: Nothing fails at activation alone: the signer holds no code at the block and all gas is forwarded to ecrecover, so EIP-8151 changes nothing until it takes real code.
- Ruled out: A gas finding: the dossier holds no replays for this address and the code fixes no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
