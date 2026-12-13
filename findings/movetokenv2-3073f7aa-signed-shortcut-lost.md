---
id: movetokenv2-3073f7aa-signed-shortcut-lost
format: 2
title: MOVE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3073f7aaa4db83f95e9fff17424f71d4751a3073'
  name: MOVETokenV2
  code: verified
  code_url: https://etherscan.io/address/0x2e2bc0e2920578e0d46d1f83787b01f1d8094695#code
  proxy_of: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8365aa031806a1ac2b31a5d3b8323020fc85dfec'
value:
  usd: 43
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e2bc0e2920578e0d46d1f83787b01f1d8094695'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3073f7aaa4db83f95e9fff17424f71d4751a3073'
  fn: totalSupply()(uint256)
  is: '902796701806456295'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x3073f7aaa4db83f95e9fff17424f71d4751a3073'
  fn: symbol()(string)
  is: MOVE
  says: the token's symbol is MOVE
  for:
  - what
- id: not-paused
  call: '0x3073f7aaa4db83f95e9fff17424f71d4751a3073'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3073f7aa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The Movement (MOVE) token proxy runs MOVETokenV2,
    whose permit relies only on ECDSA.recover with no ERC-1271 selector, while approve uses the caller as owner
    with no signature; permit has no pause guard and the token is not paused. It breaks only if a holder moves its
    own account to code, so the old LOW becomes an INFORMATIONAL migration notice. whose and project stay empty.
    The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA and requires the holder (ERC20PermitUpgradeable.sol:66-67), no 1271 selector in bytecode, direct approve beside it: PQ-19 holds; supply shows the proxy in use."
  claims: "cd8ecfe964def46ed4d9b37ce1fb245ae31b90bc8d932609cc8259f76306f996"
related: []
---

## What happens

The Movement (MOVE) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2e2bc0e2920578e0d46d1f83787b01f1d8094695#code) recovers the signer with ECDSA and requires it to be the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x2e2bc0e2920578e0d46d1f83787b01f1d8094695#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running MOVETokenV2 (MOVEToken, which inherits OpenZeppelin ERC20PermitUpgradeable, plus a LayerZero OFT). permit (ERC20PermitUpgradeable.sol lines 49-72) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals owner (line 67), then calls _approve. approve (ERC20Upgradeable.sol lines 155-159) sets the allowance of msg.sender directly. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve is unaffected. The pause in MOVETokenV2 guards only send (bridging), not permit; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: totalSupply through the proxy is 902,796,701,806,456,295 base units, while the implementation's own supply is 0; the card describes the proxy in use.
- Ruled out: a pause closing the path: whenNotPaused guards only send (MOVETokenV2.sol line 54), and paused() is false at the block.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through OpenZeppelin ECDSA, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
