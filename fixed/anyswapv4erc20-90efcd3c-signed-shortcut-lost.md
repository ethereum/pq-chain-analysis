---
id: anyswapv4erc20-90efcd3c-signed-shortcut-lost
format: 2
title: WOW token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  name: AnyswapV4ERC20
  code: verified
  code_url: https://etherscan.io/address/0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d#code
  copies: 9
  family: 077eb2a2ef24fd3cfbc9664dc37b45fc
  upgradeable: 'no'
  admin: '0xea53f634bd4bb113ee55ea679f7825d2a0dfd4a8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and transferWithPermit stop once their account takes real code; approve and transfer
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  file: AnyswapV4ERC20.sol
  line: 492
  has: address signer = ecrecover(hash, v, r, s);
  says: the signed path recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  file: AnyswapV4ERC20.sol
  line: 413
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-call
  source: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  file: AnyswapV4ERC20.sol
  line: 453
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the ECDSA check to pass and has no ERC-1271 branch
  for:
  - evidence-1
- id: permit-fn
  selector: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: transfer-fn
  selector: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  fn: transfer(address,uint256)
  says: the deployed code has a direct transfer
  for:
  - action
- id: no-1271
  bytecode: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: supply-early
  call: '0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d'
  fn: totalSupply()(uint256)
  is: '0'
  at: 12500000
  says: the supply was already zero at block 12,500,000
  for:
  - what
- id: vault-nonce
  nonce: '0xea53f634bd4bb113ee55ea679f7825d2a0dfd4a8'
  is: 0
  says: the vault account has sent no transaction by the block
  for:
  - what
- id: vault-nonce-early
  nonce: '0xea53f634bd4bb113ee55ea679f7825d2a0dfd4a8'
  is: 0
  at: 12500000
  says: and had sent none at block 12,500,000
  for:
  - what
- id: vault-plain
  code: '0xea53f634bd4bb113ee55ea679f7825d2a0dfd4a8'
  is: empty
  says: the vault is a plain account with no code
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
- who: r-90efcd3c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WOW token holders whose accounts take real code lose permit. WOWswap is a bridge token with no supply:
    nobody holds any, and its vault account has never sent a transaction. A holder can approve by an ECDSA permit
    or by a direct approve; a holder whose account takes real code loses permit. An EIP-7702 delegation keeps working.
    Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ecrecover only (AnyswapV4ERC20.sol:492) with no ERC-1271 and direct approve at line 413; checks pass, no duplicate."
  claims: "3a29a69f2d18bc8688b7dd52c9d67ef8013def72a724661794857023708c0107"
related: []
---

## What happens

WOWswap is a bridge token with no supply: nobody holds any, and its vault account has never sent a transaction. A holder can approve by an ECDSA permit or by a direct approve; a holder whose account takes real code loses permit. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x90efcd3c6c71c4e1394bd5e68d8064bf2ddf124d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit and transferWithPermit (AnyswapV4ERC20.sol, lines 441-480) build the EIP-712 or personal-sign hash and require verifyEIP712 or verifyPersonalSign, which ecrecover the signer and compare it with the named holder (lines 486-500). There is no ERC-1271 path. approve (line 411) and transfer (line 513) do the same acts by a direct call. At the block the supply is zero and was zero at block 12,500,000; the vault (mpc) is a plain account with nonce 0 that can call setMinter, then applyMinter after the delay, and so mint (lines 193-212, 240), so the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector.
- Ruled out: a closed token: supply is zero, but the vault account can still add a minter (setMinter, applyMinter, mint), so the path is not closed for good.
- Ruled out: eight other addresses run the same code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
