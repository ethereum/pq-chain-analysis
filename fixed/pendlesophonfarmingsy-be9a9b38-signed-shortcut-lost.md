---
id: pendlesophonfarmingsy-be9a9b38-signed-shortcut-lost
format: 2
title: Pendle's Sophon farming token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  name: PendleSophonFarmingSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code
  copies: 3
  family: e71d60ec19448fb4bdb82f4691629afc
  upgradeable: 'no'
  admin: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users of the share token that permit stops once their account takes real code; a direct approve call
  keeps working.
evidence_level: source
checks:
- id: contract-name
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Sophon/PendleSophonFarmingSY.sol
  line: 8
  has: contract PendleSophonFarmingSY is SYBaseWithRewards
  says: the contract at this address is PendleSophonFarmingSY, a Pendle standardized-yield share token
  for:
  - notes
- id: team
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: symbol
  call: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  fn: symbol()(string)
  is: SY-sfPEPE
  says: the token's symbol is SY-sfPEPE
  for:
  - what
- id: permit-body
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 34
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - what
- id: paused
  call: '0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4'
  fn: paused()(bool)
  is: false
  says: token transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be9a9b38-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleSophonFarmingSY (verified source, SY-sfPEPE): its permit recovers with ECDSA and must equal
    the holder with no ERC-1271 path, so a holder whose account takes real code loses permit while a direct approve
    call and EIP-7702 delegations keep working — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape.
    The token is idle at the block — totalSupply 0 and 0 calls in the address''s own 90-day read — but not paused
    and its deposit path stays permissionless, so the notice is filed with the idle state stated rather than a removal;
    the two other family copies get their own rows (a copy-hunt item for the lead). No fixed-gas issue: Solidity''s
    ecrecover builtin in the OZ 4.x ECDSA library forwards gas, and nothing fails under EIP-8151 with nobody migrating.
    Project pendle is backed by a source check of ''Pendle''s ERC20 implementation'' (PendleERC20.sol line 11);
    no holdings claim is made, so no token-inventory checks were needed. Refuters: both agreed with no objections
    (the first on the permit check, the absent ERC-1271 selector in the 16,830-byte code, the direct approve eth_call
    and the 0-supply/0-ETH state; the second checking the hardest angles — no ERC-1271 or legacy selector, the direct
    approve at PendleERC20.sol 129-132, and the on-chain symbol/supply/pause/target reads against the verified source);
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder (PendleERC20Permit.sol:49-50) with no ERC-1271 path, while approve (PendleERC20.sol:129-131) keeps the same act direct, exactly PQ-19 as filed."
  claims: "b691ab4bbb1bee04ddc5ffbc9ac4185fa94061149aed5f8c1f8f861600e643d6"
related: []
---

## What happens

The SY-sfPEPE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares are outstanding at the block and transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

PendleSophonFarmingSY (SY-sfPEPE) is a Pendle standardized-yield share token whose deposits are staked in Sophon's farming contract; its token layer is PendleERC20Permit. permit (PendleERC20Permit.sol, line 34) checks the deadline (line 43), consumes the holder's nonce, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 49; OpenZeppelin 4.x tryRecover calls the ecrecover precompile and turns an empty result into address(0), so recover reverts with 'ECDSA: invalid signature') and requires it to equal the holder (line 50) before _approve sets the allowance (line 52). No pause, owner or other guard sits on this path; transfers are not paused at the block and the token has no supply at the block. approve (PendleERC20.sol, lines 129-131) sets the caller's own allowance with no signature. Under EIP-8151 the precompile returns nothing for an account that holds real code, so that holder's permits are refused; an EIP-7702 delegated account still recovers, and every holder keeps the direct approve call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: isValidSignature appears nowhere in the verified source, and the bytecode checks look for both selectors.
- Ruled out: another signed function: the only recovery the verified source compiles is PendleERC20Permit's permit.
- Ruled out: a fixed gas amount: Solidity's ecrecover in the ECDSA library forwards the gas it needs, so the higher recovery price under EIP-8151 is paid from the caller's gas.
- Ruled out: a pause on permit: pause gates only token transfers (_beforeTokenTransfer with whenNotPaused), not permit or approve.
- Ruled out: a not-in-use removal: no shares are outstanding and this address's own 90-day call count is 0, but the token is not paused and its deposit path stays permissionless, so the signed path is not closed; the card states the idle state.
- Ruled out: two more addresses run this code (the study's family table); this card is about this address alone, whose state was read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
