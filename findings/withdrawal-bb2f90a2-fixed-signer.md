---
id: withdrawal-bb2f90a2-fixed-signer
format: 2
title: Share holders can't redeem if the fixed compliance signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Holders need the fixed signer's signature to redeem; they can't make it vouch, and no function replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9"
  name: "Withdrawal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a withdrawal contract with a new signer before the compliance signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 221
  has: address recoveredSigner = ECDSA.recover(ethSignedHash, _signature);
  says: _verifyAML recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 224
  has: if (recoveredSigner != amlSigner) revert InvalidAmlSigner();
  says: the recovered address must be a signer fixed at initialization
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 105
  has: amlSigner = _amlSignerAddress;
  says: the signer is written here, once, at initialization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  lines:
  - 252
  - 253
  has: msg.sender,
  says: the signed message names the caller, so the holder sends the request
  for:
  - what
  - justification
  - notes
- id: takes-shares
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 168
  has: shareToken.safeTransferFrom(msg.sender, address(this), _amount);
  says: a passing request moves the caller's shares into the contract
  for:
  - what
  - evidence-1
- id: signer
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: amlSigner()(address)
  is: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  says: the signer fixed at initialization is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: share
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: shareToken()(address)
  is: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  says: the share token at the block
  for:
  - what
- id: share-symbol
  call: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  fn: symbol()(string)
  is: nvYLDS
  says: the share token is nvYLDS
  for:
  - what
- id: signer-passes
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  data: '0xc0aa89a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006b2b3a1f0000000000000000000000000000000000000000000000000000000000000041ce2b6b5aed3e8b8c73b67828decd759768e05370eb0d511f955af5a47eada90f36ba9ccf8d711197a6805d2cdd0fb336038a714ed61b0dedf6666b3abe97abda1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0xfb8f41b2'
  says: "with a test signer stored, its request passes the signer check and stops only at the missing share allowance"
  for: [what, evidence-1, justification]
- id: wrong-signer
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  data: '0xc0aa89a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006b2b3a1f0000000000000000000000000000000000000000000000000000000000000041ce2b6b5aed3e8b8c73b67828decd759768e05370eb0d511f955af5a47eada90f36ba9ccf8d711197a6805d2cdd0fb336038a714ed61b0dedf6666b3abe97abda1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xd1cc7385'
  says: "the same request is refused with the real signer stored (InvalidAmlSigner)"
  for: [what, evidence-1, justification]
- id: burn-gate
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 195
  has: function burn(uint256 amount, string calldata mintTransactionHash) external onlyRole(BURN_ROLE)
  says: only a BURN_ROLE holder burns the shares handed in, which finishes a redemption
  for: [what, notes]
- id: burner-gone
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe97b137254058bd94f28d2f3eb79e2d34074ffb488d042e3bc958e0a57d2fa22'
  - '0xe2b39391d60bc5d5c44872ef8fca1dce614e4237'
  is: false
  says: "0xe2b3...4237, the only account that ever held BURN_ROLE, no longer does"
  for: [what, notes]
- id: burner-revoked
  logs: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  from: 26443909
  to: 26443909
  topics: ['0xe97b137254058bd94f28d2f3eb79e2d34074ffb488d042e3bc958e0a57d2fa22', '0x000000000000000000000000e2b39391d60bc5d5c44872ef8fca1dce614e4237']
  count: 1
  says: 'BURN_ROLE was revoked from it in block 26,443,909'
  for: [notes]
- id: burn-admin
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0a30bae60ea06f344bebb63f4eb39612b0328589ecd1132302e75991373fee2d'
  - '0x402e5fedf683ec17dc3cbb46a76c48d89c02564c'
  is: true
  says: "0x402e...564c holds the admin role of BURN_ROLE"
  for: [what, notes]
- id: regrant
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  data: '0x2f2ff15de97b137254058bd94f28d2f3eb79e2d34074ffb488d042e3bc958e0a57d2fa22000000000000000000000000e2b39391d60bc5d5c44872ef8fca1dce614e4237'
  from: '0x402e5fedf683ec17dc3cbb46a76c48d89c02564c'
  is: '0x'
  says: "that admin can grant BURN_ROLE again with one call"
  for: [what, notes]
- id: last-withdrawal
  logs: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  topic: '0x9dfef32f0f1af6520e7a4f8eff8cc6a3444943d083e156ae859ee6002c28b029'
  from: 26242315
  to: 26242315
  count: 1
  says: 'the last withdrawal here was in block 26,242,315'
  for: [notes]
- id: burns-elsewhere
  logs: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26637845
  to: 26637845
  topics: ['0x00000000000000000000000072c044c5995c20a17117c236d340848538e8bfac', '0x0000000000000000000000000000000000000000000000000000000000000000']
  count: 1
  says: 'nvYLDS is now burned from 0x72c0...bfac, as in block 26,637,845'
  for: [notes]
- id: shares-held
  call: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  fn: balanceOf(address)(uint256)
  args: ['0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9']
  is: 0
  says: 'the contract holds no nvYLDS'
  for: [what, notes]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer written once; with a test signer a request passes the check, with the real one it is refused. Dormant: BURN_ROLE has no holder, and its admin 0x402e...564c can grant it again. Holds 0. Holders send and cannot make it vouch."
  claims: "612e3e5c066e90a5bd4a67459dc0c9b916081e1d95e5e22c56852bbcfccdbfaa"
related:
- withdrawal-16d582e0-fixed-signer
---

## What happens

Redeeming nvYLDS shares here needs a signature of a compliance signer set once. If its account takes real code, requests fail and holders cannot make it vouch. It is dormant and holds nothing: nobody can burn shares handed in until the admin, 0x402e...564c, grants BURN_ROLE again.

## Evidence

- [withdraw](https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code) recovers the signature with ECDSA, requires the fixed signer, then takes the holder's shares.
- The signer is written [once, at initialization](https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code); no function writes it afterwards, and the code never asks that account.
- The signer at the block is [0x03f8...d2dc](https://etherscan.io/address/0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc), an account without code.

## Reviewer notes

### Mechanism

A direct deployment of the verified Withdrawal code that the card withdrawal-16d582e0-fixed-signer runs behind its proxy (0x35010da2e0b6e32241f0a922095b126ff1061b83). withdraw and withdrawWithPermit hash msg.sender, the amount and a deadline, and _verifyAML recovers the signer with ECDSA (line 221) and requires amlSigner (224), written only in initialize (105, once). _doWithdraw then moves the holder's nvYLDS shares (0x5965f8e28ec14b58e49569f382a50f4f0b238327) into the contract. At the block amlSigner is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc, without code. The holder sends the call and the contract never calls the signer, so its code cannot run first and vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 9,547 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9: verified, name Withdrawal
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code.
- Path: dormant. The only BURN_ROLE holder, 0xe2b3...4237, lost it in block 26,443,909; the last withdrawal was in block 26,242,315; nvYLDS is burned from 0x72c044c5995c20a17117c236d340848538e8bfac since block 26,293,521 (Xatu's logs). It holds 0 shares.
- What reopens it: 0x402e5fedf683ec17dc3cbb46a76c48d89c02564c, admin of BURN_ROLE, calls grantRole(BURN_ROLE, account); that call passes at the block. withdraw itself has no pause and still takes shares.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of withdrawal-16d582e0-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed as dormant by a second reader (#5109), who first took it for retired (#5117); the lead ruled that one call reopens it.
