---
id: arkpiapass-b24cdafd-fixed-signer
format: 2
title: Arkpia Pass whitelist mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the whitelist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  name: ArkpiaPass
  code: verified
  code_url: https://etherscan.io/address/0xb24cdafd7d273408f7235ed75aff97552e5b4152#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa42f0dcdeef6861dc8a51e3bb11be992c4d9d44d'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
unfixed: third-party
action: Open sales with the public mint, which needs no signature, if the signer's account takes real code; no function
  replaces that key.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: src/ArkpiaPass.sol
  line: 81
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer) _revert(InvalidSignature.selector);
  says: whitelistMint recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-decl
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: src/ArkpiaPass.sol
  line: 26
  has: address private signer = 0xc07064aC4aBa6A5893ab89F04e4a8913f7623C70;
  says: the signer is a private variable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-setter
  selector: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - justification
  - what
- id: signer-slot
  storage: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  slot: 13
  is: '0x00000000000000000000c07064ac4aba6a5893ab89f04e4a8913f7623c700001'
  says: the stored signer at the block is 0xc07064ac4aba6a5893ab89f04e4a8913f7623c70
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xc07064ac4aba6a5893ab89f04e4a8913f7623c70'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - notes
- id: oz-recover
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: phase-active
  call: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  fn: activePhase()(uint256)
  is: 1
  says: phase 1 is the active phase
  for:
  - evidence-2
  - justification
  - what
- id: phase-1
  call: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  fn: phases(uint256)(bool,bool,uint240)
  args:
  - 1
  is:
  - false
  - false
  - 850
  says: phase 1 has its whitelist and public mints closed, with a supply of 850
  for:
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: src/ArkpiaPass.sol
  lines:
  - 191
  - 197
  has: function setPhase(uint256 phase, bool whitelistActive, bool publicActive) public onlyOwner { Phase memory
    _phase = phases[phase]; _phase.whitelistActive = whitelistActive; _phase.publicActive = publicActive; phases[phase]
    = _phase; activePhase = phase;
  says: the owner sets which phase is active and opens or closes its whitelist and public mints
  for:
  - action
  - evidence-2
  - what
- id: mint-public
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: src/ArkpiaPass.sol
  lines:
  - 55
  - 57
  has: function mint(uint256 amount) external payable { Phase memory phase = phases[activePhase]; if (!phase.publicActive)
    _revert(SaleNotActive.selector);
  says: the public mint takes no signature and needs only the active phase's public flag
  for:
  - action
  - what
- id: owner
  call: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  fn: owner()(address)
  is: '0xa42f0dcdeef6861dc8a51e3bb11be992c4d9d44d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xa42f0dcdeef6861dc8a51e3bb11be992c4d9d44d'
  is: 24
  says: the owner is an account that has sent 24 transactions, so it is live
  for:
  - what
- id: withdraw
  source: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  file: src/ArkpiaPass.sol
  lines:
  - 289
  - 292
  has: function withdraw() external onlyOwner { address receiver = address(0x2405679aC65DB5C8FF938aFb590631304d920baD);
  says: only the owner withdraws the ETH, to a receiver fixed in the code
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  is: 120000000000000000
  says: the contract holds 0.12 ETH
  for:
  - whose
- id: minted
  storage: '0xb24cdafd7d273408f7235ed75aff97552e5b4152'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000229'
  says: the next token id is 553, so 553 passes are minted
  for:
  - notes
- id: "who-sends"
  source: "0xb24cdafd7d273408f7235ed75aff97552e5b4152"
  file: "src/ArkpiaPass.sol"
  line: 80
  has: "bytes32 hash = keccak256(abi.encodePacked(msg.sender, max, activePhase));"
  says: "whitelistMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b24cdafd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: whitelistMint accepts only the signer fixed at deployment and no function
    replaces it (the old note''s setOperatorFilteringEnabled only sets a filter flag). Both mints are closed in
    phase 1, but the live owner can reopen them, and the public mint needs no signature. INFORMATIONAL PQ-17; refuter
    agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed signer holds: whitelistMint (src/ArkpiaPass.sol:81) checks signer set only at line 26, no other line writes it, slot 13 matches; owner (nonce 24) can reopen phases via setPhase"
  claims: "d57e716efcbab3feabc298cc4510b4017d0b12500224182c65205705763cd867"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers hold the key's signature and lose the whitelist mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3af03c33668cb6fbe3503cc22e0dcadfeb341b3dadb30a2c1852367aaacb8b53"
related: []
---

## What happens

Arkpia Pass's whitelist mint needs an ECDSA signature from one signer key that no function can replace. If that account takes real code, those mints fail. Whitelisted buyers cannot make it vouch. The whitelist is closed now; the owner can reopen it or open the public mint, which needs no signature.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xb24cdafd7d273408f7235ed75aff97552e5b4152#code) recovers the signature with ECDSA and reverts unless it is the stored signer, set at deployment.
- The [owner](https://etherscan.io/address/0xa42f0dcdeef6861dc8a51e3bb11be992c4d9d44d) opens phases with setPhase; the active phase has both mints closed.

## Reviewer notes

### Mechanism

whitelistMint (ArkpiaPass.sol, lines 78-102) hashes the caller, max and activePhase, recovers the signature with OpenZeppelin ECDSA.recover (ecrecover with all gas, reverting on a zero or invalid result) and reverts with InvalidSignature unless the recovered address equals the private variable signer. signer is initialised at line 26 to 0xc070...3c70 and stored in slot 13 beside two flags; the verified source has no other line that names it, the contract is not a proxy and has no upgrade path, so the key cannot be replaced. At block 26,438,999 the signer account has no code and nonce 0; activePhase is 1, whose whitelist and public flags are both false (phase 0 still has its whitelist flag on, but it is not active). 553 of phase 1's 850 are minted. The owner, a live account with nonce 24, can reopen a phase with setPhase or setPhaseEmergency (lines 191-206), including the public mint (lines 55-76), which needs no signature. The 0.12 ETH held leaves only by the owner's withdraw, to a fixed receiver (lines 289-293). Amended text: whitelisted buyers send the key's signature and lose the whitelist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: whitelistMint has only ECDSA.recover (line 81).
- Ruled out: a function that replaces the signer: the old note named setOperatorFilteringEnabled, which only sets the operator filter flag (lines 168-170); no setter writes signer and setSigner(address) is absent from the code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 139), no fixed gas amount; the dossier lists no replays.
- Ruled out: a closed path for good: the whitelist phase is off at the block, but the live owner can turn it on again with setPhase, and phase 1 has 297 left to mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
