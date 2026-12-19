---
id: etchv2-baac4f29-rotate-signer-before-migrating
format: 2
title: Etch minting stops if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin Safe can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  name: EtchV2
  code: verified
  code_url: https://etherscan.io/address/0x718fb5af0f79995f94da2c693a831678cbd44395#code
  proxy_of: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
value:
  usd: 619
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerAddress before the current signer key's account takes real code.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000718fb5af0f79995f94da2c693a831678cbd44395'
  says: the proxy runs the EtchV2 implementation 0x718fb5af
  for:
  - notes
- id: verify
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  lines:
  - 350
  - 360
  has: signer ==
  says: verify compares the stored signer with the ECDSA-recovered address of the eth-signed hash
  for:
  - evidence-1
  - justification
  - what
- id: etch-verify
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  lines:
  - 385
  - 399
  has: ) revert ProofInvalid();
  says: etch reverts unless verify accepts the mint approval
  for:
  - evidence-1
  - what
- id: custom-verify
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  lines:
  - 464
  - 471
  has: ) revert ProofInvalid();
  says: custom reverts unless verify accepts the mint approval
  for:
  - evidence-1
  - what
- id: mint-etch
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  line: 414
  has: _mint(_recipient, etchId);
  says: one of the two mints, inside etch after verify
  for:
  - what
- id: mint-custom
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  line: 478
  has: _mint(_recipient, customId);
  says: the other mint, inside custom after verify
  for:
  - what
- id: ecrecover
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover builtin, all gas forwarded
  for:
  - what
- id: signer
  call: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  fn: signer()(address)
  is: '0x025cc1459D0313532332C14Dd3c7C4D70Dc60eA4'
  says: one signer key is set at the block
  for:
  - what
- id: signer-code
  code: '0x025cc1459d0313532332c14dd3c7c4d70dc60ea4'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: eth-on
  call: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  fn: etchEthPayments()(bool)
  is: true
  says: minting an etch with ETH is on
  for:
  - what
- id: custom-on
  call: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  fn: customEthPayments()(bool)
  is: true
  says: minting a custom etch with ETH is on
  for:
  - what
- id: supply
  call: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  fn: totalSupply()(uint256)
  is: 2517
  says: 2,517 tokens have been minted
  for:
  - what
- id: setter
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  lines:
  - 204
  - 210
  has: signer = _newSigner;
  says: setSignerAddress, admin role only, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
  is: true
  says: the Safe 0xa57ec3a6 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe needs 4 owner signatures
  for:
  - evidence-2
  - what
- id: owners
  call: '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
  fn: getOwners()(address[])
  is:
  - '0x5F28978037BD493ed3BaA8E38946E96A75eE90d6'
  - '0x9b60FC593E1d8845453Be1dd423e29504ff58B03'
  - '0x2dd4Fb855D11323655da29a4d3cd4b7ab2B62054'
  - '0xbDe17F0392a73Cf64bD97098A72f07896D6D5B31'
  - '0xc6a5384B6D26482fbC01e988B200E95f35F321BD'
  - '0x2C7f7Eb0d8F759D2E55742C571d745133E837458'
  - '0xCC0257030eDB02C2ec48A7A49579fbD8485EFE49'
  - '0x94FD99293cb4D80c5ed626cEEfd82ceD77C5Ab4C'
  says: the admin Safe has 8 owners
  for:
  - what
- id: withdraw
  source: '0x718fb5af0f79995f94da2c693a831678cbd44395'
  file: contracts/EtchV2.sol
  lines:
  - 246
  - 249
  has: '(bool sentTreasury, ) = treasury.call{value: address(this).balance}("");'
  says: the ETH held goes only to the treasury, by an admin call
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbaac4f293fdc8edd61bffef7230fb8a8fb1c2e5c'
  is: 343096026230654071
  says: the proxy holds 0.343 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-baac4f29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''tokens exist'' is wrong; totalSupply only counts mints (burn does not decrement); say
    ''2,517 tokens have been minted'' (the card was edited after this answer)'
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtchV2 (a proxy, the address in use for implementation 0x718fb5af, removed earlier as never used
    alone): a mint needs an approval signed with ECDSA by one stored signer key; the admin, a 4-of-8 Safe whose
    owners are all EOAs, replaces it with setSignerAddress. A migration notice (PQ-17), INFORMATIONAL. The refuter
    objected that totalSupply is a mint counter (burn does not decrement it), so ''2,517 tokens exist'' was wrong:
    the reader changed it to ''2,517 tokens have been minted''. The 0.343 ETH is paid out only by the admin''s withdrawEth.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All mints go through verify() ecrecover against one stored signer (EtchV2.sol:350-360, _mint only at 414/478); setSignerAddress (204-210) is admin-only; no other mint path or 1271."
  claims: "0230153f5549f1246aefd8433baf4c51c3ad9e543ae09bc660f909ac09675d4b"
related: []
---

## What happens

Etch mints a token only against a mint approval signed by its one stored signer key, recovered with ECDSA; minting is on and 2,517 tokens have been minted. If that key's account takes real code, every mint fails until the admin, a 4-of-8 Safe, sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x718fb5af0f79995f94da2c693a831678cbd44395#code) compares the ECDSA-recovered address of each mint approval with the stored signer.
- setSignerAddress replaces the signer; only the admin role can call it, held by [this Safe](https://etherscan.io/address/0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30).

## Reviewer notes

### Mechanism

The proxy runs EtchV2 (0x718fb5af). mintEtchEth/mintEtchErc20 call etch, mintCustomEth/mintCustomErc20 call custom; both require verify(keccak256(recipient, target, arweaveId, expiry, msg.sender), signature), which compares signer with ECDSA recover of the eth-signed hash (lines 350-360, 385-399, 464-471). _mint is called only at lines 414 and 478, inside etch and custom. OpenZeppelin's recover takes 65-byte signatures and calls the ecrecover builtin with all gas. setSignerAddress (lines 204-210) is onlyRole(DEFAULT_ADMIN_ROLE); the Safe 0xa57ec3a6 (version 1.3.0, 4 of 8 owners) holds that role. Mint fees go straight to the treasury with a full-gas call; withdrawEth (admin only) sends the balance to the treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a mint without the signature: _mint is reached only from etch and custom, both of which require verify (lines 385-399, 464-471, 414, 478).
- Ruled out: an ERC-1271 path for a signer with code: verify only compares the recovered address (lines 350-360).
- Ruled out: a fixed gas amount: the ECDSA library calls the ecrecover builtin, which forwards all gas (ECDSAUpgradeable.sol line 152).
- Ruled out: the key being unset or already a contract: the signer is set and has no code at the block (signer, signer-code).
- Ruled out: an implementation used alone: the implementation 0x718fb5af is filed separately as not in use; this proxy is the address in use (proxy-slot).
- Ruled out: a 2,300-gas ETH exit: mint fees and withdrawEth use call with all gas (lines 246-248, 430).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
