---
id: tough-97307ffd-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  name: Tough
  code: verified
  code_url: https://etherscan.io/address/0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x158fff8e94bcbd3c3bbd8892fac0b1ba06de8d25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signer matches
  for:
  - evidence-1
- id: ecrecover
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile directly
  for:
  - what
- id: approve-body
  source: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve takes the caller as owner and sets the allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: no-delegatebysig
  bytecode: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  has: '0xe63a562e'
  absent: true
  says: the code holds no delegateBySig selector
  for:
  - notes
- id: supply
  call: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  fn: symbol()(string)
  is: USDT
  says: the chain's symbol is USDT
  for:
  - notes
- id: name
  call: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  fn: name()(string)
  is: USD Tether
  says: the chain's token name is USD Tether
  for:
  - notes
- id: code
  code: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  is: contract
  bytes: 9636
  says: the address holds contract code
  for:
  - notes
- id: not-proxy
  storage: '0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns a recovered address only when its code is empty or exactly an EIP-7702 delegation indicator
  for:
  - action
  - justification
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
- who: r-97307ffd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The token at this address is in use (totalSupply 1,000, no proxy): the deployed code has the
    ERC-20 permit selector, which recovers with ECDSA and requires the owner, with no ERC-1271 path, beside a working
    direct approve. A holder whose account takes real code loses permit while approve acts for msg.sender: migration
    notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The verified source names the contract Tough while
    name() on chain is USD Tether and symbol() USDT; the card keeps the tool''s name and records the mismatch. Corrections
    to the author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deployed code has the ERC-20 permit selector and recovers with ECDSA requiring the owner with no ERC-1271 path, approve acts for msg.sender, and the token has supply at this address."
  claims: "70102b27f4ddeba846752d4db49ba7c6dec274d806c2739f0dca6f2637fdc029"
related: []
---

## What happens

The token at this address lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x97307ffd58d6e8d8a84616ab641b00f75e25c8bb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Tough inherits ERC20, ERC20Burnable, Ownable, ERC20Permit and ERC20FlashMint; its constructor mints the initial supply to a recipient. permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) checks the deadline, builds the EIP-712 digest with the owner's nonce, and recovers the signer with ECDSA.recover on line 59; the recovered address must equal the named owner (line 60) before _approve sets the allowance (line 64). ECDSA.recover reaches ecrecover on ECDSA.sol line 148. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so ECDSA.recover reverts and permit fails for that holder; an EIP-7702 delegation still recovers. The verified source names the contract Tough, while the chain answers name() 'USD Tether' and symbol() 'USDT'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the deployed code, and permit has no such branch.
- Ruled out: another signed function: the source of every inherited contract recovers a signature only in permit, and the deployed code has no delegateBySig selector.
- Ruled out: a fixed gas amount on the way to ecrecover: ECDSA.sol line 148 calls the precompile directly with all gas; no capped call.
- Ruled out: a signature checked later after another party relied on it: permit is checked and used in the same call, so this is a migration notice, not a rated finding.
- Ruled out: an unused implementation or retired copy: the EIP-1967 implementation slot is empty, the address holds contract code and totalSupply() is 1,000 tokens at the block.
- Ruled out: a template mismatch: the verified source names the contract Tough while the chain answers name() 'USD Tether' and symbol() 'USDT'; the permit and approve selectors are present in the deployed bytecode, so the functions cited run here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
