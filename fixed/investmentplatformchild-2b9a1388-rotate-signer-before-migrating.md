---
id: investmentplatformchild-2b9a1388-rotate-signer-before-migrating
format: 2
title: Stored signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the signer, an admin, can replace
  its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  name: InvestmentPlatformChild
  code: verified
  code_url: https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code
  proxy_of: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  copies: 4
  family: 96a57acd40e8944a2971d8869baaa6d7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setAssignedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: clone
  code: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of contract code at the block
  for:
  - evidence-3
  - what
- id: init
  call: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  fn: initialized()(bool)
  is: true
  says: the clone is initialized at the block
  for:
  - evidence-3
  - what
- id: signer
  call: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  fn: assignedSigner()(address)
  is: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  says: the stored signer is 0x01c64afbc2d3074325098c1546dfb5171881b101
  for:
  - action
  - evidence-2
  - what
- id: signer-eoa
  code: '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: empty
  says: the stored signer has no code at the block
  for:
  - evidence-3
- id: admin-signer
  call: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  fn: isAdmins(address)(bool)
  args:
  - '0x01c64afbc2d3074325098c1546dfb5171881b101'
  is: true
  says: the stored signer is an admin of the clone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-ecdsa
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: contracts/InvestmentPlatformChild.sol
  lines:
  - 71
  - 72
  has: address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, "Invalid signature");
  says: claim recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - what
- id: contribute-ecdsa
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: contracts/InvestmentPlatformChild.sol
  lines:
  - 91
  - 92
  has: address recovered = ECDSA.recover(digest, signature); require(recovered == assignedSigner, "Invalid signature");
  says: contribute recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: contracts/InvestmentPlatformChild.sol
  lines:
  - 143
  - 147
  has: function setAssignedSigner( address _assignedSigner ) public onlyAdmin { assignedSigner = _assignedSigner;
    }
  says: setAssignedSigner replaces the stored signer and is restricted to admins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: contracts/AdminManager.sol
  lines:
  - 7
  - 9
  has: require(isAdmins[msg.sender], "Not an admin");
  says: the onlyAdmin modifier requires isAdmins[msg.sender]
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-empty
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: OpenZeppelin ECDSA treats an empty ecrecover result as an invalid signature
  for:
  - what
- id: oz-recover
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 89
  - 93
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg); return recovered;
    }
  says: ECDSA.recover reverts with the error from tryRecover
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return empty for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: token
  call: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  fn: token()(address)
  is: '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  says: the token slot is set to the clone's own address
  for:
  - notes
- id: settoken
  source: '0xd7411a965b8c5f7195a4281a7d4194442502295b'
  file: contracts/InvestmentPlatformChild.sol
  lines:
  - 155
  - 159
  has: function setToken( IERC20 _token ) public onlyAdmin { token = _token; }
  says: an admin can replace the token with another contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4'
  is: 0
  says: the clone holds no ETH at the block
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
- who: r-2b9a1388, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This initialized clone trusts a stored signer that its admin replaces with setAssignedSigner,
    and the stored signer is itself an admin. The study filed the row LOW; a notice that breaks only when that key
    holder moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part,
    noting that claim would revert until an admin sets the token while contribute''s signature check is live. No
    correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: claim and contribute recover the signer with ECDSA and require the stored address, which is an admin that can call setAssignedSigner."
  claims: "97faf46dd7db81353a05e0e7d2e0357ad27872af46bb8e159b3b9d001c3758f0"
related: []
---

## What happens

This clone is initialized; its stored signer is also an admin. claim and contribute recover the signer with ECDSA and require that stored address. If the signer's account takes real code, both checks fail; it can call setAssignedSigner to replace its key first. An EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xd7411a965b8c5f7195a4281a7d4194442502295b#code) recovers the signer with ECDSA in claim and contribute and requires it to equal assignedSigner.
- setAssignedSigner replaces the stored signer, and the [signer](https://etherscan.io/address/0x01c64afbc2d3074325098c1546dfb5171881b101) is an admin that can call it.
- The [clone](https://etherscan.io/address/0x2b9a1388694b9fb721df9ca7ab2e3caa0448b1f4) is initialized and its stored signer has no code at the block.

## Reviewer notes

### Mechanism

InvestmentPlatformChild is an EIP-1167 clone of 0xd7411a965b8c5f7195a4281a7d4194442502295b. claim (lines 61-82) marks the requested ids, hashes the Claim and recovers the signature with ECDSA.recover (line 71), then requires recovered == assignedSigner (line 72); it then calls the factory and token.transfer. contribute (lines 84-97) is onlyAdmin and checks the same recovered address against assignedSigner (lines 91-92) before updating nonces and totalContributed and calling the factory. setAssignedSigner (lines 143-147) writes assignedSigner and is onlyAdmin (AdminManager.sol lines 7-9). At the block the clone is initialized, assignedSigner is 0x01c64afbc2d3074325098c1546dfb5171881b101 (an EOA with no code, and isAdmins(signer) is true), and token() is the clone's own address, so claim's token.transfer would revert until an admin calls setToken (lines 155-159). EIP-8151 makes ecrecover return empty when the recovered account has real code; OpenZeppelin ECDSA.recover treats a zero address as an invalid signature and reverts (ECDSA.sol lines 142-145 and 89-92), so both signature checks fail for a migrated signer. The signer can call setAssignedSigner itself first because it is an admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claim and contribute call ECDSA.recover on the signature and compare with assignedSigner; no isValidSignature call exists.
- Ruled out: signer unset or already a contract: assignedSigner() is 0x01c64afbc2d3074325098c1546dfb5171881b101 and its code is empty at the block; isAdmins(signer) is true.
- Ruled out: unreachable setter: setAssignedSigner is onlyAdmin and the signer itself is an admin, so it can call it.
- Ruled out: path closed by the token: token() is the clone's own address so claim's transfer would revert, but setToken is onlyAdmin and contribute does not use token; the signature check in both functions is still live.
- Ruled out: fixed gas: ECDSA.recover forwards all gas to ecrecover; no constant below 6,100 is given.
- Ruled out: a replay or activity: the dossier has no scan, traces or replays for this row; the row records no calls in the 90 days to the block.
- Ruled out: copies: 4 addresses run this code; this card covers this address alone.
- Ruled out: EIP-7702: an account with a delegation still recovers, so only an account with real code stops counting.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
