---
id: withdrawal-16d582e0-fixed-signer
format: 2
title: 'Share holders can''t redeem if the fixed compliance signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Holders need the fixed signer''s signature to redeem; they can''t make it vouch, and no function replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16d582e0a2e21450c107c7d118c88f0ad318790b'
  name: Withdrawal
  code: verified
  code_url: https://etherscan.io/address/0x35010da2e0b6e32241f0a922095b126ff1061b83#code
  proxy_of: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  copies: 5
  family: 4e9949fcf8d0d50fd8323ff3a86df6dd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Deploy a withdrawal contract with a new signer before the compliance signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  file: contracts/Withdrawal.sol
  line: 221
  has: address recoveredSigner = ECDSA.recover(ethSignedHash, _signature);
  says: _verifyAML recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  file: contracts/Withdrawal.sol
  line: 223
  has: if (recoveredSigner == address(0)) revert InvalidAmlSignature();
  says: the recovered address must be a signer fixed at initialization
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  file: contracts/Withdrawal.sol
  line: 105
  has: amlSigner = _amlSignerAddress;
  says: the signer is written here, once, at initialization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x16d582e0a2e21450c107c7d118c88f0ad318790b'
  fn: amlSigner()(address)
  is: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  says: A signer fixed at initialization is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc at the block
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
- id: who-sends
  source: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  file: 'contracts/Withdrawal.sol'
  lines: [252, 253]
  has: 'msg.sender,'
  says: 'the signed message names the caller, so the holder sends the request'
  for:
  - what
  - justification
  - notes
- id: takes-shares
  source: '0x35010da2e0b6e32241f0a922095b126ff1061b83'
  file: 'contracts/Withdrawal.sol'
  line: 168
  has: 'shareToken.safeTransferFrom(msg.sender, address(this), _amount);'
  says: 'a passing request moves the caller''s shares into the contract'
  for:
  - what
  - evidence-1
- id: share
  call: '0x16d582e0a2e21450c107c7d118c88f0ad318790b'
  fn: 'shareToken()(address)'
  is: '0x82c9e80f0e099bf61e061ee96e23df605388d902'
  says: 'the share token at the block'
  for:
  - what
- id: share-symbol
  call: '0x82c9e80f0e099bf61e061ee96e23df605388d902'
  fn: 'symbol()(string)'
  is: 'nvYLDS'
  says: 'the share token is nvYLDS'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both withdraw functions bind msg.sender and need amlSigner, written once in initialize; share holders can't redeem but keep their shares"
  claims: "00b9db50df1d7469a09e5d19a6f442ab35c7b28c25fa495e8cce51ec22f71f8d"
related: []
---

## What happens

Holders hand in nvYLDS shares here to redeem them, and each request needs a signature of an anti-money-laundering signer set once. If that signer's account takes real code, every request fails. Holders keep their shares but can't redeem them here, and they can't make the signer vouch.

## Evidence

- [withdraw](https://etherscan.io/address/0x35010da2e0b6e32241f0a922095b126ff1061b83#code) recovers the signature with ECDSA, requires the fixed signer, then takes the holder's shares.
- The signer is written [once, at initialization](https://etherscan.io/address/0x35010da2e0b6e32241f0a922095b126ff1061b83#code); no function writes it afterwards, and the code never asks that account.
- The signer at the block is [0x03f8…d2dc](https://etherscan.io/address/0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/Withdrawal.sol 122-129) and withdrawWithPermit (142-159) hash msg.sender, the amount and a deadline (248-258), and _verifyAML (216-227) recovers the signer with ECDSA (221) and requires amlSigner (224), written only in initialize (105, once). _doWithdraw (167-171) then moves the holder's shares into the contract and emits an event naming the payment token; the payment itself is made outside this contract. The other state-changing function, burn, is for a role holder. Under EIP-8151 ecrecover returns nothing for an account with real code, so both calls revert before any shares move; an EIP-7702 delegation still recovers. The holder sends the call and the contract never calls the signer, so its code cannot run first and vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: share holders lose and cannot make the key vouch, and no direct call replaces it.
