---
id: pendlestratasrusdesy-c69c8735-signed-shortcut-lost
format: 2
title: SY-srUSDe holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc69c87351bf66cab8e5676d6f2d4b63299ad0835'
  name: PendleStrataSRUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xecca325130bd367a2438337f5164b9ae562e66fe#code
  proxy_of: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  copies: 2
  family: 48ab01db1f1aa55086d3d4bfbe7b3ae1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 394
impact: liveness
action: Approve spenders with a direct approve call from the account once it has real code, instead of signing a
  permit.
evidence_level: source
checks:
- id: recover
  source: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: _approve(owner, spender, value);
  says: permit requires the recovered signer to be the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - evidence-1
  - what
- id: mint
  source: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: shares are minted to depositors, so the balances permit approves are users'
  for:
  - whose
- id: supply
  call: '0xc69c87351bf66cab8e5676d6f2d4b63299ad0835'
  fn: totalSupply()(uint256)
  is: '215817694994808248728036'
  says: users hold about 215,818 shares at the block
  for:
  - whose
- id: team
  source: '0xecca325130bd367a2438337f5164b9ae562e66fe'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Strata/PendleStrataSRUSDESY.sol
  line: 8
  has: contract PendleStrataSRUSDESY is PendleERC4626NoRedeemWithAdapterSY
  says: the verified source names the contract as Pendle's SY wrapper
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c69c8735, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-srUSDe: permit is ECDSA only with no ERC-1271, so a holder with real code loses permit
    but approve stays open (the pause blocks only transfers). INFORMATIONAL PQ-19, project pendle from the verified
    contract name. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (PendleERC20PermitUpg.sol:51-52), no isValidSignature; approve (PendleERC20Upg.sol:144-146) stays open by direct call"
  claims: "42b9460f230cf92886e638178f442a5560210d044f1e8935214c393959f27f66"
related: []
---

## What happens

Pendle's SY-srUSDe token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account moves to real code can no longer use permit; an EIP-7702 delegation keeps working, and direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xecca325130bd367a2438337f5164b9ae562e66fe#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xecca325130bd367a2438337f5164b9ae562e66fe#code) sets the allowance of the caller itself and takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleStrataSRUSDESY, an SY token (name SY Strata Senior USDe) whose shares are minted to depositors in deposit (SYBaseUpg.sol line 60). permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (line 51), requires signer == owner (line 52) and calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (PendleERC20Upg.sol lines 144-146) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At block 26,438,999 the token is not paused and has a supply of about 215,818 shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55) and the implementation code has no isValidSignature selector.
- Ruled out: a gas amount fixed in the code: OpenZeppelin's ECDSA.recover uses the ecrecover builtin, which forwards the available gas.
- Ruled out: an unused address: the proxy is initialized (name and a non-zero totalSupply at the block) and not paused.
- Ruled out: a pause blocking approve: the pause hook guards only transfers (_beforeTokenTransfer), and paused() is false at the block.
- Ruled out: the other address running this code is a separate row; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
