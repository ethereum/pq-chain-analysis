---
id: blindboxnft-106cc6c6-rotate-signer-before-migrating
format: 2
title: 'BlindBoxNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  name: BlindBoxNFT
  code: verified
  code_url: https://etherscan.io/address/0x106cc6c681ec0693e03e0c2857ac7e86010abc06#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fc83d1eb0487411b41448ca256fb1ab3acffdc2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: guard-2b
  call: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: MAX_SUPPLY()(uint256)
  is: 2000
  says: MAX_SUPPLY is 2000 at the block
  for:
  - notes
- id: recover
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: contracts/BlindBoxNFT.sol
  line: 99
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: publicMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: contracts/BlindBoxNFT.sol
  line: 100
  has: require(recovered == signerAddress, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: contracts/BlindBoxNFT.sol
  line: 137
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: signerAddress()(address)
  is: '0x670b5649815f12c54b2877b6f1a2791f005f96a8'
  says: The signer it keeps in storage is 0x670b5649815f12c54b2877b6f1a2791f005f96a8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x670b5649815f12c54b2877b6f1a2791f005f96a8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: publicMint(bytes,uint256)
  says: the code has publicMint, the function the signed path enters through
  for:
  - notes
- id: guard-1a
  call: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: paused()(bool)
  is: false
  says: 'guard: !(paused()) holds at the block'
  for:
  - notes
- id: guard-1
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: '@openzeppelin/contracts/utils/Pausable.sol'
  line: 82
  has: if (paused()) {
  says: 'guard: !(paused()) holds at the block'
  for:
  - notes
- id: guard-2a
  call: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: nextTokenId()(uint256)
  is: 9
  says: 'guard: nextTokenId <= MAX_SUPPLY holds at the block'
  for:
  - notes
- id: guard-2
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: contracts/BlindBoxNFT.sol
  line: 56
  has: require(nextTokenId <= MAX_SUPPLY, "Max supply reached");
  says: 'guard: nextTokenId <= MAX_SUPPLY holds at the block'
  for:
  - notes
- id: guard-3a
  call: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  fn: publicStartTime()(uint256)
  is: 1751784324
  says: 'guard: block.timestamp >= publicStartTime holds at the block'
  for:
  - notes
- id: guard-3
  source: '0x106cc6c681ec0693e03e0c2857ac7e86010abc06'
  file: contracts/BlindBoxNFT.sol
  line: 68
  has: require(block.timestamp >= publicStartTime, "Public mint not started");
  says: 'guard: block.timestamp >= publicStartTime holds at the block'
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
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm publicMint's live ECDSA-only stored-signer path and owner-only signer replacement; PQ-17 fits and no duplicate exists."
  claims: "c71ba04eda702a2da9eeaf4fa891570b1d51217c27e97c02546c91ef665f4a53"
related: []
---

## What happens

BlindBoxNFT accepts a call to publicMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [publicMint](https://etherscan.io/address/0x106cc6c681ec0693e03e0c2857ac7e86010abc06#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x106cc6c681ec0693e03e0c2857ac7e86010abc06#code) changes the signer; only the owner can call it.
- The signer at the block is [0x670b…96a8](https://etherscan.io/address/0x670b5649815f12c54b2877b6f1a2791f005f96a8), an account without code.

## Reviewer notes

### Mechanism

publicMint (contracts/BlindBoxNFT.sol, line 83) recovers a signer on line 99 and tests it on line 100 against the signer it keeps in storage (signerAddress() returns 0x670b5649815f12c54b2877b6f1a2791f005f96a8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/BlindBoxNFT.sol, line 137) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through publicMint is open at the block: !(paused()) (@openzeppelin/contracts/utils/Pausable.sol, line 82; paused() is False); nextTokenId <= MAX_SUPPLY (contracts/BlindBoxNFT.sol, line 56; nextTokenId is 9; MAX_SUPPLY is 2000); block.timestamp >= publicStartTime (contracts/BlindBoxNFT.sol, line 68; publicStartTime is 1751784324) hold.
- Ruled out: The source lines, the function that changes the signer and the signer were read at this contract, and every check was run here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
