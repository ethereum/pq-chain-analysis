---
id: sodiumwallet-0575b0b8-signed-shortcut-lost
format: 2
title: Sodium wallet rejects borrower signatures once the borrower takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path is lost only when the borrower's account takes real code; direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0575b0b8ac37ade745297f625507cab7e6704326'
  name: SodiumWallet
  code: verified
  code_url: https://etherscan.io/address/0xe92157e147b77f29aa1b56cb35f6ace031e4fa80#code
  proxy_of: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  copies: 41
  family: dab79135d2efe093afb629401f547955
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers the wallet's ERC-1271 signature check stops once their account takes real code; direct wallet
  calls still work.
evidence_level: source
checks:
- id: state
  storage: '0x0575b0b8ac37ade745297f625507cab7e6704326'
  slot: '0x0'
  is: '0x00000000000000000000af1c962f799954e2a43ffdea5acaa942d53e1f840001'
  says: slot 0 holds initialized = 1 and the stored borrower address
  for:
  - evidence-3
  - what
- id: clone
  code: '0x0575b0b8ac37ade745297f625507cab7e6704326'
  is: contract
  bytes: 45
  says: the address is a 45-byte EIP-1167 clone contract
  for:
  - evidence-3
- id: impl
  bytecode: '0x0575b0b8ac37ade745297f625507cab7e6704326'
  has: e92157e147b77f29aa1b56cb35f6ace031e4fa80
  says: the clone code names implementation 0xe92157e147b77f29aa1b56cb35f6ace031e4fa80
  for:
  - evidence-3
- id: isv
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: contracts/SodiumWallet.sol
  lines:
  - 82
  - 88
  has: 'function isValidSignature(bytes32 hash, bytes memory signature) external view returns (bytes4) { address
    signer = ECDSA.recover(hash, signature); require(signer == borrower, "Sodium Wallet: Signature must be made
    by borrower "); return 0x1626ba7e; }'
  says: isValidSignature recovers the signer with ECDSA and requires it to equal the stored borrower
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 132
  - 158
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is returned as InvalidSignature
  for:
  - evidence-1
  - what
- id: throw
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 28
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts with invalid signature
  for:
  - what
- id: onlyb
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: contracts/SodiumWallet.sol
  lines:
  - 26
  - 29
  has: 'require(msg.sender == borrower, "Sodium Wallet: Borrower only");'
  says: onlyBorrower requires the caller to be the stored borrower
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: contracts/SodiumWallet.sol
  lines:
  - 41
  - 45
  has: ) external payable override onlyBorrower {
  says: execute is restricted to the borrower
  for:
  - action
  - evidence-2
  - what
- id: weth
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: contracts/SodiumWallet.sol
  line: 90
  has: function withdrawETH(uint256 amount) external payable onlyBorrower {
  says: withdrawETH is restricted to the borrower
  for:
  - action
  - evidence-2
  - what
- id: wweth
  source: '0xe92157e147b77f29aa1b56cb35f6ace031e4fa80'
  file: contracts/SodiumWallet.sol
  line: 94
  has: function withdrawWETH(uint256 amount) external onlyBorrower {
  says: withdrawWETH is restricted to the borrower
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151: ecrecover returns no address for a recovered account with real code; a 7702 delegation still
    recovers'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0575b0b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized EIP-1167 wallet clone whose ERC-1271 checks ECDSA against
    the live borrower EOA; direct borrower calls stay open'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; card matches verified source of the SodiumWallet implementation and the EIP-8151 rule; initialized clone with borrower set, direct borrower calls stay open."
  claims: "21b965ebf7fc0ddf5f4998590cfb5e673fb8a8463b1a740baf25975570e9110a"
related: []
---

## What happens

This initialized wallet validates ERC-1271 signatures by ECDSA against its borrower. Once the borrower's account takes real code, ecrecover returns no address and the check fails; an EIP-7702 delegation still recovers. The borrower can still call execute, withdrawETH and withdrawWETH directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe92157e147b77f29aa1b56cb35f6ace031e4fa80#code) recovers the signer with ECDSA and requires it to equal the stored borrower.
- [execute, withdrawETH and withdrawWETH](https://etherscan.io/address/0xe92157e147b77f29aa1b56cb35f6ace031e4fa80#code) check the caller is the borrower, so direct calls stay open.
- [The wallet](https://etherscan.io/address/0x0575b0b8ac37ade745297f625507cab7e6704326#readContract) is an initialized clone whose borrower is set.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the verified SodiumWallet implementation 0xe92157e147b77f29aa1b56cb35f6ace031e4fa80; storage slot 0 holds initialized = 1 and borrower 0xaf1c962f799954e2a43ffdea5acaa942d53e1f84. isValidSignature (contracts/SodiumWallet.sol lines 82-88) calls ECDSA.recover(hash, signature); recover (ECDSA.sol lines 88-92) calls tryRecover (lines 132-158), which rejects a high s, calls the ecrecover precompile (line 152), maps address(0) to InvalidSignature (lines 153-155) and reverts with ECDSA: invalid signature (line 27). On success the recovered signer must equal the stored borrower (SodiumWallet.sol line 85), else it reverts, and it returns 0x1626ba7e (line 87). Under EIP-8151 ecrecover returns no address when the recovered account has real code, so once the borrower's account takes real code the check fails; an EIP-7702 delegation still recovers. Direct calls stay: execute (lines 41-45, with registry call permissions at lines 54-57), withdrawETH (line 90) and withdrawWETH (line 94) all carry onlyBorrower (lines 26-29), requiring msg.sender == borrower.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 branch for a signer with real code: isValidSignature calls ECDSA.recover only and never calls the signer's account (SodiumWallet.sol lines 82-88; ECDSA.sol lines 132-158).
- Ruled out: a closed or paused path: isValidSignature is external view with no access control, pause or setter; slot 0 shows initialized = 1 with borrower 0xaf1c962f799954e2a43ffdea5acaa942d53e1f84 set.
- Ruled out: an uninitialized implementation row: this address is a 45-byte EIP-1167 clone naming implementation 0xe92157e147b77f29aa1b56cb35f6ace031e4fa80, initialized with its borrower set.
- Ruled out: another signed function in the source: ECDSA.recover appears only in isValidSignature; the other external functions use onlyBorrower, onlyCore or no guard.
- Ruled out: a different pattern: the borrower keeps direct calls to the wallet, so the signed path is a shortcut and not the only exit.
- Ruled out: a replay: the dossier has no scan leads or replays for this address, so the finding rests on the verified source and the EIP-8151 rule.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
