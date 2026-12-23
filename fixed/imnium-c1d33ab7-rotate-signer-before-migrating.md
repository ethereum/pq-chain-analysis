---
id: imnium-c1d33ab7-rotate-signer-before-migrating
format: 2
title: 'Imnium: replace the allowlist signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is shut. If the owner reopens it, a signer on real code breaks presale mints; the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  name: Imnium
  code: verified
  code_url: https://etherscan.io/address/0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9aa20fcfb5c5d8e0137e5f6c7507abac2ebecd0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Set a new allowlist signer with setWhitelistAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: key
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 19
  - 20
  has: address private whitelistAddress = 0x813eeb1bBEf2de2689e428e56C00254341c8Bc57;
  says: the allowlist key is one address kept in storage, given this value at deployment
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 131
  - 133
  has: referenceAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature check passes only when the address recovered with ECDSA equals the reference address
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 155
  - 162
  has: verifyAddressSigner( whitelistAddress, hashMessage(max, msg.sender), signature ), "SIGNATURE_VALIDATION_FAILED"
  says: presaleMint reverts unless the signature over (max, caller) recovers to the stored allowlist key
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: OpenZeppelin ECDSA 4.5.0 calls ecrecover with all gas and treats an empty answer as an invalid signature
  for:
  - what
- id: setter
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 89
  - 91
  has: function setWhitelistAddress(address _newAddress) public onlyOwner { require(_newAddress != address(0), "CAN'T
    PUT 0 ADDRESS"); whitelistAddress = _newAddress;
  says: setWhitelistAddress, owner-only, writes a new non-zero allowlist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: an onlyOwner function accepts a call from the owner and from no one else
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entry
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 148
  - 152
  has: function presaleMint( uint256 amount, uint256 max, bytes calldata signature ) external payable whenNotPaused
    {
  says: presaleMint is the external entry of the signed path and runs only while the contract is not paused
  for:
  - what
- id: pause-gate
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  line: 51
  has: require(paused == false, "Contract is paused");
  says: whenNotPaused reverts while paused is true
  for:
  - evidence-3
- id: window
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  line: 164
  has: presaleStart > 0 && block.timestamp >= presaleStart,
  says: the presale needs presaleStart set and reached; it has no end time
  for:
  - evidence-3
  - justification
  - what
- id: wallet-cap
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 168
  - 169
  has: (publicStart > 0 && block.timestamp >= publicStart) || tokensMinted[msg.sender] + amount <= max,
  says: the signed per-wallet limit applies only until publicStart is reached
  for:
  - notes
- id: cap
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  line: 172
  has: 'require(supply + amount <= maxSupply, "Imnium: SOLD OUT !");'
  says: a presale mint must fit under maxSupply
  for:
  - evidence-3
  - justification
  - what
- id: price-gate
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  line: 173
  has: 'require(msg.value >= presalePrice * amount, "Imnium: INVALID PRICE");'
  says: a presale mint pays presalePrice per token
  for:
  - notes
- id: mint
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 175
  - 177
  has: tokensMinted[msg.sender] += amount; _safeMint(msg.sender, amount);
  says: 'the last state changes of the signed path: the caller''s counter and the mint to the caller'
  for:
  - notes
- id: switch
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 118
  - 119
  has: function switchPause() public onlyOwner { paused = !paused;
  says: the owner pauses and unpauses
  for:
  - notes
- id: set-start
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 94
  - 95
  has: function setPresaleStart(uint256 _newStart) public onlyOwner { presaleStart = _newStart;
  says: the owner sets the presale start
  for:
  - evidence-2
  - justification
  - what
- id: set-pprice
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 106
  - 107
  has: function setPresalePrice(uint256 _newPrice) public onlyOwner { presalePrice = _newPrice;
  says: the owner sets the presale price
  for:
  - notes
- id: set-max
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 110
  - 111
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner { maxSupply = _maxSupply;
  says: the owner sets the supply cap
  for:
  - evidence-2
  - justification
  - what
- id: public
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  lines:
  - 180
  - 192
  has: 'require(msg.value >= price * amount, "Imnium: Insuficient funds");'
  says: 'publicSaleMint needs no signature but charges price, not presalePrice, with a maxPublicMint limit per wallet:
    other terms'
  for:
  - notes
- id: owner-mint
  source: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  file: contracts/Imnium.sol
  line: 199
  has: function airdrop(address[] calldata addresses) external onlyOwner {
  says: minting without a signature and without payment is owner-only
  for:
  - notes
- id: signer
  storage: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  slot: '0x13'
  is: '0x000000000000000000000000813eeb1bbef2de2689e428e56c00254341c8bc57'
  says: 'whitelistAddress (storage slot 19) at the block: the allowlist key presaleMint trusts'
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x813eeb1bbef2de2689e428e56c00254341c8bc57'
  is: empty
  says: the allowlist key's account has no code at the block, so its signatures still recover
  for:
  - notes
- id: owner
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: owner()(address)
  is: '0xe9aa20fcfb5c5d8e0137e5f6c7507abac2ebecd0'
  says: the owner at the block, who can replace the key and reopen the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: supply
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: totalSupply()(uint256)
  is: 1777
  says: '1,777 tokens exist at the block, equal to maxSupply: no presale mint fits under the cap'
  for:
  - evidence-3
  - justification
  - what
- id: max
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: maxSupply()(uint256)
  is: 1777
  says: the supply cap at the block is 1,777 (the source's 4,444 was lowered with setMaxSupply)
  for:
  - evidence-3
  - justification
  - what
- id: pstart
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: presaleStart()(uint256)
  is: 0
  says: 'presaleStart is 0 at the block, so the presale''s start test fails: the presale is shut'
  for:
  - evidence-3
  - justification
  - what
- id: pubstart
  call: '0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2'
  fn: publicStart()(uint256)
  is: 1645297140
  says: the public start, 2022-02-19 18:59 UTC, is past at the block, so presaleMint would not apply the signed
    per-wallet limit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1d33ab7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Imnium is an NFT whose presale mint accepts only an ECDSA signature from one stored allowlist
    key (OpenZeppelin ECDSA 4.5, no ERC-1271 path, no direct twin: the public mint is on other terms). PQ-17, INFORMATIONAL
    (was LOW): nothing breaks unless the key''s account takes real code, and the owner replaces the key with setWhitelistAddress.
    Dormant at the block: the presale start is zero and the supply equals the cap of 1,777; the owner, an account
    without code, can reopen it. The old note''s ''the signer is the owner'' is wrong: it is a separate stored key.
    No correction by the reader; the refuter agreed and noted that raising the cap would also open the public mint,
    on its own terms.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (Imnium.sol 155-162) needs the stored key; setWhitelistAddress is owner-only; presaleStart 0 and supply 1,777 = cap give the dormant state the card states."
  claims: "4a9375161712f39d354b6a4bd18f0a3e59c42cbee6dbada89cda26c3f4e418be"
related: []
---

## What happens

Imnium's presale mint needs an ECDSA signature from one stored allowlist key. The presale is shut at the block: its start is unset and supply is at the 1,777 cap; the owner can reopen it. Then a key on real code fails every presale mint until the owner replaces it. EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2#code) recovers the signer with ECDSA and reverts unless it equals the allowlist key kept in storage.
- The [owner](https://etherscan.io/address/0xe9aa20fcfb5c5d8e0137e5f6c7507abac2ebecd0) can replace the key with setWhitelistAddress, and can reopen the presale with setPresaleStart and setMaxSupply.
- At the block the [contract](https://etherscan.io/address/0xc1d33ab708c9624bfaf3a5366027ab03d8306bf2#readContract) is not paused, but its presale start is zero and its 1,777 tokens equal its supply cap, so a presale mint reverts.

## Reviewer notes

### Mechanism

presaleMint (contracts/Imnium.sol, lines 148-178) is whenNotPaused (line 51). It requires verifyAddressSigner(whitelistAddress, keccak256(abi.encode(max, msg.sender)), signature) (lines 155-162); verifyAddressSigner (lines 126-134) compares the stored key with OpenZeppelin ECDSA 4.5.0 recover, which calls ecrecover and reverts on an empty answer (ECDSA.sol, lines 169-171). Then: presaleStart set and reached (line 164); the per-wallet limit max, only until publicStart (lines 168-169); totalSupply + amount <= maxSupply (line 172); the price (line 173); tokensMinted and _safeMint (lines 175-177). whitelistAddress is private, storage slot 19, replaced by the owner-only setWhitelistAddress (lines 89-92). State at the block: dormant. presaleStart is 0 and totalSupply equals maxSupply (1,777), so lines 164 and 172 each revert a presale mint; the owner reopens it with setPresaleStart and setMaxSupply. The signed message has no nonce or expiry, so a 2022 allowlist signature is accepted again once the presale reopens with the same key. Under EIP-8151 the recovery returns nothing once the key's account has real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the verified source has no isValidSignature call and no SignatureChecker; its only isContract test is the receiver check on the minter (ERC721A.sol, line 443).
- Ruled out: a direct twin: publicSaleMint (line 180) needs no signature but is on other terms (price, a maxPublicMint limit per wallet); airdrop (line 199) and forceMint (line 211) are owner-only. All are under the same supply cap.
- Ruled out: the path closed for good: the two guards that shut it have owner-only setters (setPresaleStart, line 94; setMaxSupply, line 110) and owner() is not the zero address, so it is dormant. The owner's code and nonce were not read; a key is presumed live.
- Ruled out: the key unset or on real code: slot 19 holds 0x813eeb1b…bc57, the source's value, and that account has no code at the block.
- Ruled out: the other guards: paused() is false; publicStart() is past (2022-02-19), so the per-wallet limit would not apply on reopening; the presale price was not read: two guards already shut the path.
- Ruled out: the earlier note that the trusted signer is the owner: the recovered address is compared with whitelistAddress, a separate stored key that the owner only sets.
- Ruled out: an implementation or retired copy: not a proxy, no copy in the dossier, and 1,777 tokens live here.
- Ruled out: replays: none recorded for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
