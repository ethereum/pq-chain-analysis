---
id: pendlesolvberabtcsy-67e58f02-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, and approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67e58f0240b432e78795dc010716e54b70c609d7'
  name: PendleSolvBeraBTCSY
  code: verified
  code_url: https://etherscan.io/address/0xc875e3b8aed24cc54c4750d790036d631f6cacbd#code
  proxy_of: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  copies: 2
  family: 8fee3567e76466a3ac72bb55aa8613fd
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve by a direct call, as permit will reject their signatures.
evidence_level: source
checks:
- id: permit-deadline
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's own guard is the signature's deadline
  for:
  - what
- id: permit-recover
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: ecdsa-import
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 13
  has: import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
  says: permit uses the ECDSA library, not a SignatureChecker
  for:
  - what
- id: approve-fn
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 144
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve is a direct call any holder can make
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance, the same act as permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-write
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 276
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no pause check
  for:
  - notes
- id: pause-hook
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause stops transfers, mints and burns, not approvals
  for:
  - what
- id: impl-locked
  source: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 28
  has: _disableInitializers();
  says: the implementation cannot be initialized at its own address
  for:
  - notes
- id: impl-slot
  storage: '0x67e58f0240b432e78795dc010716e54b70c609d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c875e3b8aed24cc54c4750d790036d631f6cacbd'
  says: the proxy runs the PendleSolvBeraBTCSY code at the block
  for:
  - what
- id: no-1271
  bytecode: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shl
  bytecode: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  has: 0b135d3f
  absent: true
  says: nor 0x0b135d3f, the form a compiler may shift left one bit to build the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: in-use
  call: '0x67e58f0240b432e78795dc010716e54b70c609d7'
  fn: totalSupply()(uint256)
  args: []
  is: 120900119399055
  says: shares are in circulation, so holders exist who can sign permits
  for:
  - what
- id: paused
  call: '0x67e58f0240b432e78795dc010716e54b70c609d7'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: impl-owner
  call: '0xc875e3b8aed24cc54c4750d790036d631f6cacbd'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: nothing was set up at the implementation's own address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-67e58f02, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Pendle SolvBeraBTC SY proxy''s share
    permit checks ECDSA only; approve stays open. Live: the pause covers transfers only. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (PendleERC20PermitUpg.sol:51-52), approve sets caller's allowance (PendleERC20Upg.sol:144-147); no 1271 selector, not paused at block"
  claims: "cd1398d3e3392c77d1da839e76a6f0c28dfa7c4f936567d468651893961e1b83"
related: []
---

## What happens

This yield token takes approvals by a direct call or by an ECDSA-signed permit checked only against the holder's address; permit is open at the block and transfers are not paused. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc875e3b8aed24cc54c4750d790036d631f6cacbd#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xc875e3b8aed24cc54c4750d790036d631f6cacbd#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation slot points at the PendleSolvBeraBTCSY code. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the EIP-712 Permit with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. approve (PendleERC20Upg.sol, lines 144-147) calls _approve for the caller. _approve (lines 272-278) writes the allowance; the pause hook sits on _beforeTokenTransfer (SYBaseUpg.sol, line 178), which transfers, mints and burns run, not _approve. So the only guards on permit are its deadline and nonce, both per signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit uses ECDSA.recover only (line 51), imports ECDSA, not SignatureChecker (line 13), and the implementation's code holds neither form of the ERC-1271 selector.
- Ruled out: the pause as a guard of permit: whenNotPaused is on _beforeTokenTransfer only (SYBaseUpg.sol, line 178); _approve (lines 272-278) has no pause check.
- Ruled out: the implementation as the address in use: its constructor disables initializers (SYBaseUpg.sol, line 28) and its own owner is unset; this proxy is what users call.
- Ruled out: another recovery: the code recovers a signature only in permit; EIP712Upgradeable only builds the hash.
- Ruled out: another copy of the proxy code is a different address and has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
