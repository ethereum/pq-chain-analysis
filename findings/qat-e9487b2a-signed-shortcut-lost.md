---
id: qat-e9487b2a-signed-shortcut-lost
format: 2
title: QAT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  name: QAT
  code: verified
  code_url: https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code
  copies: 1
  admin: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call keeps
  working.
evidence_level: source
checks:
- id: name
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: name()(string)
  is: Quil Qat
  says: the token's name is Quil Qat
  for:
  - what
- id: symbol
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: symbol()(string)
  is: QAT
  says: the token's symbol is QAT
  for:
  - what
- id: decimals
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: decimals()(uint8)
  is: 8
  says: the token has 8 decimals
  for:
  - what
- id: supply
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: totalSupply()(uint256)
  is: '99999999900000000'
  says: the supply is 999,999,999 QAT
  for:
  - what
- id: owner
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: owner()(address)
  is: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  says: the token's stored owner at the block
  for:
  - what
- id: owner-bal
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: '99999999900000000'
  says: the owner holds the whole supply, 999,999,999 QAT
  for:
  - what
- id: permit-fn
  selector: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit function is in the runtime code
  for:
  - what
- id: permit-recover
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner argument, the holder whose allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 72
  has: _approve(owner, spender, value);
  says: a matching signature sets that holder's allowance
  for:
  - what
- id: permit-live
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  data: '0xd505accf000000000000000000000000271f6440eb429f4675d7321a09fc1d0308b39c07000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4e065f5ec0fa43d7523e066a0412385702b74538e3dd7ff8571aa548b8b43dce7927b9ac0ade6fb2be1feceb37095c206abcaaa52c9a6b0f76cb72d02d7b5719'
  from: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'permit runs at the block: a well-formed signature by another key is refused at the comparison with the
    holder'
  for:
  - what
- id: approve-fn
  selector: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: approve(address,uint256)
  says: the direct approve is in the runtime code
  for:
  - what
- id: approve-body
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance, with no signature
  for:
  - evidence-2
  - what
- id: approve-live
  call: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x271f6440eb429f4675d7321a09fc1d0308b39c07'
  is: true
  says: the direct approve works for the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ecrecover
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, plain or in the shifted form some builds compile
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint-owner
  source: '0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  lines:
  - 75
  - 76
  has: return _signer == owner();
  says: 'the signed mint''s recovered signer must be the stored owner: another issue, the first card on this address'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9487b2a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: QAT, second issue: the token (verified source at its own address, 999,999,999 QAT held by the owner
    EOA) has ERC20Permit permit (ERC20Permit.sol 54-72) recovering the holder with the ecrecover precompile (ECDSA.sol
    139) and requiring it to equal the owner argument, with no ERC-1271 selector in source or runtime code; approve
    is the direct ungated path and returns true from the owner at the block. A holder whose account takes real code
    loses only permit; an EIP-7702 delegation keeps working. A migration notice: PQ-19, INFORMATIONAL, liveness.
    The card names the address''s first card (qat-e9487b2a-rotate-signer-before-migrating, the stored-signer issue)
    in related. Refuter agreed on every part; no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit recovers the signer with the ecrecover precompile and requires it to equal the holder argument, no ERC-1271 selector is in source or runtime code, the direct approve is ungated and live at the block, and the related first card covers the stored-signer issue, not this one."
  claims: "7259472f93f561843f04edbdd7025331d6f4205558894c8b996d3ce8ba636740"
related: [qat-e9487b2a-rotate-signer-before-migrating]
---

## What happens

The QAT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block the owner holds the whole supply of 999,999,999 QAT.

## Evidence

- [permit](https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks a holder's contract to confirm a signature.
- [approve](https://etherscan.io/address/0xe9487b2a13ad59d33502ccd1d93ede06d3aa604c#code) sets the caller's own allowance without a signature, and a call from the owner returns true at the block.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 54-72) builds the EIP-712 digest over Permit(owner, spender, value, nonce, deadline), recovers the signer with ECDSA.recover (line 69), which is the ecrecover precompile (ECDSA.sol, line 139), and requires the recovered address to equal the owner argument, the holder whose allowance is set (line 70), before setting that allowance (line 72). approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. At the block both paths run: a call of permit with a well-formed signature by another key reverts with the equality check's message, and approve from the owner returns true. The runtime code holds neither ERC-1271 selector, so no path asks a holder's account; the code's only other recovery is the signed mint, whose signer must be the stored owner (a different party and issue). Under EIP-8151 the precompile returns nothing for an account with real code, so that holder's permit reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit's only signature check is the comparison with its owner argument (lines 69-70), and the runtime code holds neither 0x1626ba7e (plain, nor in the shifted 0x0b135d3f form some builds compile) nor 0x20c13b0b.
- Ruled out: a direct path missing: approve sets the caller's own allowance with no signature (lines 136-140), and a call from the owner succeeds at the block.
- Ruled out: the signed mint folded in: mintWithSignature recovers a signature too, but its signer must be the stored owner, the first card on this address (a stored-signer notice); a different issue for a different party.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all its gas; no gas amount is fixed in the code, and the dossier lists no replay of a real transaction.
- Ruled out: a closed path: permit and approve have no pause, window or cap in the source, and both were called at the block.
- Ruled out: not in use: the token's whole supply of 999,999,999 QAT exists and is held by its owner at the block, so the permit path has a live counterparty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
