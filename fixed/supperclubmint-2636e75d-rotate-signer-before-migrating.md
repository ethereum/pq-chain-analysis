---
id: supperclubmint-2636e75d-rotate-signer-before-migrating
format: 2
title: SupperClub whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  name: SupperClubMint
  code: verified
  code_url: https://etherscan.io/address/0x605031b9a69e075502826d61d9d3d4e55562ccf5#code
  proxy_of: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  copies: 2
  family: d295824694809a162ae6ea05a59e8d73
  upgradeable: 'yes'
  admin: '0x41b4afb13cfce3bfe4aec17014cb4a95be2597a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new designated signer with setDesignatedSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  file: contracts/utils/SupperClubWhitelist.sol
  line: 41
  has: return ECDSAUpgradeable.recover(digest, supper.signature);
  says: the whitelist entry's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - notes
- id: match
  source: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  file: contracts/SupperClubMint.sol
  line: 57
  has: require(getSigner(_whitelist) == designatedSigner
  says: WhitelistMint requires the recovered signer to equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  file: contracts/SupperClubMint.sol
  line: 64
  has: _mint(_whitelist.userAddress, _amount);
  says: a matching signature mints NFTs to the listed address
  for:
  - what
- id: setter
  source: '0x605031b9a69e075502826d61d9d3d4e55562ccf5'
  file: contracts/SupperClubMint.sol
  lines:
  - 76
  - 79
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner can replace the designated signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: designatedSigner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the stored signer key at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: paused
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: paused()(bool)
  is: false
  says: the mint is not paused
  for:
  - what
- id: start
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: whitelistStartTime()(uint256)
  is: 1658707200
  says: the whitelist mint opened on 2022-07-25
  for:
  - what
- id: sold
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: whitelistSpotSold()(uint256)
  is: 1
  says: one whitelist spot has been sold
  for:
  - what
- id: cap
  call: '0x2636e75db1c7e625d057dcd9e07bdc1102927068'
  fn: whitelistSpotCap()(uint256)
  is: 313
  says: the whitelist cap is 313 spots
  for:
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
- who: r-2636e75d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SupperClub mint proxy: whitelist mints need an ECDSA signature of the stored designatedSigner (the
    live owner''s own key, 136 transactions), no ERC-1271; the owner can replace it with setDesignatedSigner. Mint
    open (1 of 313 spots). Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WhitelistMint (SupperClubMint.sol:57) matches an ecrecover-only signer to designatedSigner, owner-settable (76-79); paused false, start passed, 1/313 sold: path live as stated"
  claims: "c042fc6b0bc7db14f299c2b3828a05fb42b1525277ef52b5f102ee32231ad78f"
related: []
---

## What happens

SupperClub mints a whitelist NFT to an address once the stored signer signs that address with ECDSA. If the signer's account takes real code, its signatures stop matching until the owner sets another signer; an EIP-7702 delegation keeps working. The mint is open, with 1 of 313 spots taken.

## Evidence

- [WhitelistMint](https://etherscan.io/address/0x605031b9a69e075502826d61d9d3d4e55562ccf5#code) requires the ECDSA signer of the whitelist entry to equal the stored designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0x605031b9a69e075502826d61d9d3d4e55562ccf5#code) lets the owner replace the key; at the block the owner is the signer's own address.

## Reviewer notes

### Mechanism

The proxy runs SupperClubMint. WhitelistMint (SupperClubMint.sol lines 54-65) is gated by whenNotPaused, checks block.timestamp >= whitelistStartTime, recovers the EIP-712 signer of whitelist(address userAddress) through ECDSAUpgradeable.recover (SupperClubWhitelist.sol line 41, which calls ecrecover and reverts on a zero result), requires it to equal designatedSigner (line 57), requires userAddress == msg.sender, the spot cap and the individual cap of 1, then mints to userAddress (line 64). The function is not payable. setDesignatedSigner (lines 76-79, onlyOwner) replaces the key with any nonzero address. At block 26,438,999: designatedSigner and owner are both 0xb9c4...f57b, an account with no code and nonce 136; paused is false; whitelistStartTime 1658707200 (2022-07-25) has passed; whitelistSpotSold is 1 of whitelistSpotCap 313; maxSupply 333 and totalSupply 1. The ProxyAdmin 0x41b4...97a0 is owned by the same account. Because the owner acts by msg.sender, it can still call setDesignatedSigner after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the recovery goes through ecrecover only (ECDSAUpgradeable lines 171-174), with no isValidSignature call in the source.
- Ruled out: a closed path: paused is false, the start time has passed and 312 whitelist spots remain at the block.
- Ruled out: unused implementation: this address is the proxy that holds the state (designatedSigner, owner, totalSupply 1 read through it); another address of the same deployer runs similar code and is not covered by this card.
- Ruled out: a rated issue: the code forwards all gas to the recovery and nothing breaks unless the signer's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
