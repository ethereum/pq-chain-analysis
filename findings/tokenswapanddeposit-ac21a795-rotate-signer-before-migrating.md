---
id: tokenswapanddeposit-ac21a795-rotate-signer-before-migrating
format: 2
title: Withdrawal signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless signers move to real code, and the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  name: TokenSwapAndDeposit
  code: verified
  code_url: https://etherscan.io/address/0xac21a795a233b52f0b8a8ddd61709f6802a0797b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x837b4bb0486ee6e9122bbc2a832cbb0285859b7a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 200
impact: liveness
action: Replace a signer with updateSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: contracts/core/TokenSwapAndDeposit.sol
  line: 252
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: contracts/core/TokenSwapAndDeposit.sol
  lines:
  - 253
  - 254
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: each recovered address must be the named signer and in the stored list
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-erc20
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: contracts/core/TokenSwapAndDeposit.sol
  lines:
  - 299
  - 301
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawErc20 recovers and checks signatures the same way
  for:
  - evidence-1
  - what
- id: two
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: contracts/core/TokenSwapAndDeposit.sol
  lines:
  - 243
  - 245
  has: require(allSigners[0] != allSigners[1],"can not be same signer");
  says: at least two signatures from two different signers are required
  for:
  - what
- id: zero-revert
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is rejected
  for:
  - what
- id: rotate
  source: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  file: contracts/core/TokenSwapAndDeposit.sol
  lines:
  - 356
  - 362
  has: function updateSigners(address[] memory newSigners) public onlyOwner {
  says: the owner replaces the three stored signers without any signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  fn: owner()(address)
  is: '0x837b4bb0486ee6e9122bbc2a832cbb0285859b7a'
  says: the owner who can call updateSigners
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x837b4bb0486ee6e9122bbc2a832cbb0285859b7a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac21a795a233b52f0b8a8ddd61709f6802a0797b'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac21a795, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenSwapAndDeposit (verified): withdrawETH and withdrawErc20 need ECDSA signatures from 2 of
    3 stored signers (all no code, live); the live owner replaces them with updateSigners, no signature needed.
    PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawETH/withdrawErc20 (lines 235-310) ECDSA.recover against the 3 stored signers; onlyOwner updateSigners (356-363) rotates them; owner and signers have no code at the block."
  claims: "3ec5c482ce0bcf8c38d4d5eb45ab00e9b1481c3678d7a54877081a27d57683a7"
related: []
---

## What happens

This deposit router releases ETH or tokens it holds only when two different stored signers sign the withdrawal with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [withdrawETH and withdrawErc20](https://etherscan.io/address/0xac21a795a233b52f0b8a8ddd61709f6802a0797b#code) recover each signature with ECDSA and require it to be one of the three stored signers.
- [updateSigners](https://etherscan.io/address/0xac21a795a233b52f0b8a8ddd61709f6802a0797b#code) lets the owner, an account without code, install three new signers.

## Reviewer notes

### Mechanism

withdrawETH (lines 235-266) and withdrawErc20 (lines 281-310) hash the order with the contract's address, recover each signature with OpenZeppelin 4.9 ECDSA.recover (lines 252, 299), require it to equal the signer named in the call and to be in the stored list (isAllowedSigner, lines 317-325). At least two signatures are required and the first two named signers must differ (lines 243-245), so any two of the three stored signers suffice. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 139-141), which is what EIP-8151 returns for a signer with real code; there is no ERC-1271 path. updateSigners (lines 356-363) is onlyOwner and installs exactly three distinct new signers without any signature. The owner at the block is 0x837b4bb0486ee6e9122bbc2a832cbb0285859b7a, an account without code. The three stored signers are 0x22c89137525b593dd2a18434348b550ffa5984fe, 0x5cdded5ea50ae7973943394de17ab51c365254dd and 0x2a2a180373391915738ab1f89a1b258893361964, all without code. deposit and depositETH, the functions users call, check no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: withdrawETH and withdrawErc20 have none (lines 251-255, 298-302).
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery uses the Solidity ecrecover call with all gas forwarded, no fixed gas amount; the dossier lists no replays and no recoveries in the traced latest transactions, which are depositETH calls.
- Ruled out: the owner path: updateSigners needs no signature, only a call from the owner, so the owner moving to real code does not stop rotation.
- Ruled out: a single migrating signer stopping withdrawals: any two of the three stored signers suffice (lines 243-245, 317-325), so only two migrating signers stop them until the owner replaces them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
