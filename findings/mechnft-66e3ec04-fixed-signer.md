---
id: mechnft-66e3ec04-fixed-signer
format: 2
title: Whitelist mints stop if MechNFT's fixed whitelist signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; buyers send the call and cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  name: MechNFT
  code: verified
  code_url: https://etherscan.io/address/0x66e3ec04d1697f3b405b05d9f1d542303d6383d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde28c662b52a2fe0d0648f043163f43707ee0e3a'
value:
  usd: 37
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while whitelist mints are wanted, or deploy a new
  contract with a new signer.
evidence_level: source
checks:
- id: signer-const
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1617
  has: address public constant whitelistSigner = 0x21aE3B48BA6876D9298E37F0A56c8d51339C6e74;
  says: whitelistSigner is a constant fixed in the code, written nowhere else
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: mint-check
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  lines:
  - 1729
  - 1733
  has: whitelistSigner == recoverSigner_94g(_whitelistToken)
  says: a whitelist mint requires the whitelist phase and a signature recovering to whitelistSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1845
  has: return ecrecover(finalhash, v, r, s);
  says: the signature is recovered with the ecrecover precompile directly, with no ERC-1271 path and no call to
    the signer
  for:
  - evidence-1
  - justification
  - what
- id: senderhash
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1840
  has: bytes32 senderhash = keccak256(abi.encodePacked(msg.sender));
  says: the signed hash commits to the caller, so only the buyer named in a voucher can send it
  for:
  - justification
  - what
- id: mint-public
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  lines:
  - 1723
  - 1727
  has: function whitelistMint_rhh(uint256 tokenQuant, bytes memory _whitelistToken)
  says: the whitelist mint is public and payable
  for:
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1754
  has: _mint(msg.sender, tokenCounter);
  says: a passing mint issues the token to the caller
  for:
  - what
- id: phase
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  lines:
  - 1812
  - 1815
  has: function setMintPhase(MintPhase phase, uint256 maxAmount) public onlyOwner
  says: the owner sets the mint phase and maxMint
  for:
  - evidence-3
  - what
- id: vrffee
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  lines:
  - 1793
  - 1800
  has: requestRandomness(keyHash, fee);
  says: the owner-only chainLinkGetSeed spends the LINK held on Chainlink VRF fees
  for:
  - whose
- id: pubmint
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  lines:
  - 1760
  - 1764
  has: liveStatus == MintPhase.Open
  says: the public mint requires the Open phase
  for:
  - notes
- id: ownermint
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1708
  has: function ownerMint(uint256 tokenQuant) public payable virtual onlyOwner
  says: the owner mint is owner-only
  for:
  - notes
- id: fee
  source: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  file: MechNFT.sol
  line: 1646
  has: fee =   2* 10 ** 18;
  says: the Chainlink VRF fee is 2 LINK
  for:
  - notes
- id: live
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: liveStatus()(uint8)
  is: 0
  says: the mint phase is Closed (0) at the block
  for:
  - evidence-3
  - what
- id: signer-call
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: whitelistSigner()(address)
  is: '0x21ae3b48ba6876d9298e37f0a56c8d51339c6e74'
  says: the whitelist signer at the block
  for:
  - evidence-2
- id: owner-call
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: owner()(address)
  is: '0xde28c662b52a2fe0d0648f043163f43707ee0e3a'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: counter
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: tokenCounter()(uint256)
  is: 1668
  says: 1,668 tokens are minted at the block
  for:
  - evidence-3
- id: supply
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: maxSupply()(uint256)
  is: 10001
  says: the supply cap is 10,001 at the block
  for:
  - evidence-3
- id: maxmint
  call: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: maxMint()(uint256)
  is: 0
  says: the per-minter cap is 0 at the block
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  is: '4001410000000000000'
  says: the contract holds 4.00141 LINK at the block
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: signer-code
  code: '0x21ae3b48ba6876d9298e37f0a56c8d51339c6e74'
  is: empty
  says: the whitelist signer account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x21ae3b48ba6876d9298e37f0a56c8d51339c6e74'
  is: 4
  says: the whitelist signer account has sent 4 transactions
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xde28c662b52a2fe0d0648f043163f43707ee0e3a'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xde28c662b52a2fe0d0648f043163f43707ee0e3a'
  is: 145
  says: 'the owner account has sent 145 transactions: a live key'
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: eip1967
  storage: '0x66e3ec04d1697f3b405b05d9f1d542303d6383d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover when the recovered account has real code; an EIP-7702 delegation
    still recovers
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66e3ec04, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: MechNFT: whitelistMint_rhh recovers an ECDSA signature from the constant whitelistSigner over
    msg.sender (MechNFT.sol 1840) and mints; buyers send it and cannot make the signer vouch: PQ-17 INFORMATIONAL
    migration notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. The whitelist path is
    dormant at the block (liveStatus 0 Closed, maxMint 0) but the live owner (no code, nonce 145) can reopen it
    with setMintPhase; 1,668 of 10,001 tokens minted. The 7 held is 4.00141 LINK, the operator''s own (spent only
    by the owner through chainLinkGetSeed on VRF fees; no ETH). No setter for the signer, no ERC-1271. Refuter r-66e3ec04
    agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist mint recovers via ecrecover to a constant signer, buyer sends the call so no-vouch holds, phase closed and owner can reopen; checks match source and chain."
  claims: "7aebcc52427fa72b0fe766ef89b8443e470ea448a6a6717ec7ace5607b319603"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the whitelist signature and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "5feaff2724b6976a682a84cdd5c06e7757833f13c6ad21fb422189320b5272da"
related: []
---

## What happens

MechNFT mints to a whitelisted buyer who sends a signature from a signer key fixed in code. If that signer's account takes real code, recovery fails and mints revert: the buyer loses the mint, the signer does not lose, and cannot make it vouch. The whitelist phase is off; the owner can reopen it.

## Evidence

- [whitelistMint_rhh](https://etherscan.io/address/0x66e3ec04d1697f3b405b05d9f1d542303d6383d5#code) recovers the caller's signature with ecrecover and requires it to equal the fixed whitelistSigner.
- [The signer](https://etherscan.io/address/0x21aE3B48BA6876D9298E37F0A56c8d51339C6e74) is a constant in the code with no setter, and its account has no code at the block (nonce 4).
- [At the block](https://etherscan.io/address/0x66e3ec04d1697f3b405b05d9f1d542303d6383d5#code) the whitelist phase is off, 1,668 of 10,001 tokens are minted, and the live owner can reopen it.

## Reviewer notes

### Mechanism

whitelistMint_rhh (MechNFT.sol 1723-1757) requires liveStatus == MintPhase.Whitelist and whitelistSigner == recoverSigner_94g(_whitelistToken) (1729-1733). recoverSigner_94g (1834-1846) splits the 65-byte signature, hashes keccak256(abi.encodePacked(msg.sender)) with the signed-message prefix and returns ecrecover(finalhash, v, r, s); it never calls the signer and has no ERC-1271 path. whitelistSigner is a public constant (1617); no function replaces it and the contract is not a proxy. The hash binds msg.sender (1840) and the token goes to msg.sender (1754). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so the comparison fails and whitelist mints revert; the contract never calls the signer, so its code cannot run first in a buyer's call to vouch. At the block liveStatus is 0 (Closed), tokenCounter 1668 of maxSupply 10001, maxMint 0; the live owner can call setMintPhase (1812-1815, onlyOwner). The contract holds 4.00141 LINK, spent only by the owner through chainLinkGetSeed (1793-1800) on VRF fees, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recoverSigner_94g calls ecrecover directly (line 1845); the isValidSignature selector is absent from the runtime code.
- Ruled out: a way to replace the key: whitelistSigner is a constant (line 1617), not a proxy, the EIP-1967 slot is zero, and owner functions write only phase, maxMint, metadata, seed, ownership and ETH.
- Ruled out: a key already unusable: whitelistSigner has no code and nonce 4 at the block.
- Ruled out: a path closed for good: the phase is Closed and maxMint 0, but the owner is live (no code, nonce 145) and setMintPhase (1812-1815, onlyOwner) writes both; 1,668 of 10,001 are minted.
- Ruled out: the same act by a direct call: publicMint_1VS needs the Open phase (1760-1764); ownerMint is onlyOwner (1708).
- Ruled out: a break with nobody migrating: ecrecover forwards all gas; the dossier lists no replay.
- Ruled out: a signature another party already acted on: the voucher is checked in the same call that mints.
- Ruled out: the interim no-vouch reading: the buyer loses the mint and the signer key does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: a vouch by the signer: the mint takes only the signature and never calls the signer, and the hash binds msg.sender (1840), so the signer's code cannot run first in a buyer's transaction; the signer can call it only for its own address.
- Ruled out: value: no ETH held; the 4.00141 LINK is spent on VRF fees by the owner through chainLinkGetSeed.
- Ruled out: copies: none in the dossier; this address alone runs the code.
- Ruled out: a sender gas limit: no replay in the dossier; the recovery forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
