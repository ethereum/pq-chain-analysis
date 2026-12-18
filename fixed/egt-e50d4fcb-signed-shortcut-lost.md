---
id: egt-e50d4fcb-signed-shortcut-lost
format: 2
title: EGT permit signature stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses the signed path; the direct approve call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  name: EGT
  code: verified
  code_url: https://etherscan.io/address/0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving the holder's account to real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  file: EGT.sol
  line: 272
  has: require(holder == ecrecover(digest, v, r, s), "invalid-permit");
  says: the permit path accepts only the signature whose recovered address equals the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  file: EGT.sol
  lines:
  - 275
  - 277
  has: _allowed[holder][spender] = amount;
  says: a passing permit writes the holder's allowance
  for:
  - what
- id: approve-direct
  source: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  file: EGT.sol
  lines:
  - 66
  - 70
  has: approve(address spender, uint256 value) public returns (bool) { _allowed[msg.sender][spender] = value;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-zero
  call: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block, so nobody holds it
  for:
  - what
- id: register-open
  source: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  file: EGT.sol
  lines:
  - 212
  - 217
  has: require(!isMember[msg.sender]);
  says: register accepts any address that is not yet a member
  for:
  - notes
- id: buy-member
  source: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  file: EGT.sol
  lines:
  - 222
  - 226
  has: function buy() public payable { require(isMember[msg.sender]);
  says: buy is open to any registered member
  for:
  - notes
- id: gtdao-code
  code: '0x340942963663fcb0a206c2010544ad91bddbed25'
  is: contract
  bytes: 2027
  says: the dividend contract that buy() pays holds 2,027 bytes of code at the block
  for:
  - notes
- id: code-size
  code: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  is: contract
  bytes: 4130
  says: the deployed code at the block is the 4,130-byte token, not a delegation or an empty account
  for:
  - notes
- id: permit-selector
  selector: '0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the deployed bytecode contains the permit function this card describes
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
- who: r-0xe50d4fcb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The EGT token: its DAI-style permit recovers the holder with ecrecover and requires the recovered
    address to equal the holder named in the call, with no ERC-1271 selector in the code and no other signature
    path, so a holder whose account takes real code loses the signed path while direct approve keeps working; an
    EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration
    notice. The token is dormant at the block (totalSupply 0, so nobody holds it and nothing is at stake today)
    and register, buy and permit carry no owner, pause or window that closes them, so the paths stay open. Author
    and refuter agree; the row''s 90-day activity figure stays a reviewer note the card does not claim; no correction
    was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check matches the verified source: permit requires holder == ecrecover (EGT.sol:272) beside direct approve (66-70), no ERC-1271, owner or pause guard, and the path is live."
  claims: "16eaf118f6c3116ba2024112402ae13d9b58e7f7d95b1136764abffc0bae19ad"
related: []
---

## What happens

The EGT token sets an allowance from a DAI-style permit signature beside a direct approve call. At this block the token has no supply, so nobody holds it. A holder whose account takes real code loses the permit signature and keeps approving directly; an EIP-7702 delegation keeps working.

## Evidence

- `permit` (line 272 of the [verified source](https://etherscan.io/address/0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3#code)) requires the holder to equal the address `ecrecover` returns.
- `approve` (lines 66-70 of the [verified source](https://etherscan.io/address/0xe50d4fcb6c1c843fce2ae782cb5431f912203ef3#code)) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (lines 256-278) hashes the DAI-style Permit message with the token's DOMAIN_SEPARATOR, requires holder to equal the address ecrecover returns (line 272), checks the expiry and the per-holder nonce, then writes _allowed[holder][spender] as unlimited or zero. approve (lines 66-70) writes the same mapping for msg.sender directly, and transferFrom spends it. The code has one ecrecover call and no ERC-1271 branch. The token is not a proxy, has no owner or admin function, and nothing pauses permit, register or buy: register (lines 212-220) accepts any address that is not yet a member and buy (lines 222-239) accepts any member, paying the dividend contract at 0x340942963663fcB0a206c2010544ad91bDdbED25, which holds 2,027 bytes of code at the block. At block 26,438,999 totalSupply() returns 0, so nobody holds the token, and the study's row counted no transaction calling it in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: the code has one ecrecover call, in permit (line 272), and no isValidSignature anywhere, so a signer with code is asked no other way.
- Ruled out: A stored or replaceable signer: the recovered address is compared with the holder named in the call, not with stored state, and the token has no owner function that could set one.
- Ruled out: The path closed for good: permit, register and buy have no pause, no window and no admin gate; register accepts any non-member and buy any member, and the dividend contract buy() pays holds code at the block.
- Ruled out: A proxy, clone or copy: the deployed code is 4,130 bytes at the block and carries the permit selector; the dossier's reads show no proxy slot set and the study's tables list no copies.
- Ruled out: A rated issue beside the notice: permit calls the precompile with all forwarded gas (line 272), with no fixed gas amount, and the study's tables list no replay for this address, so nothing here fails under the change with nobody migrating.
- Ruled out: Money held: the tool reads 0.00 ETH and no priced tokens at the block, and totalSupply() is 0, so no holder funds sit here; the notice concerns the signed path, not money held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
