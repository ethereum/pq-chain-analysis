---
id: hoftoken-fed04513-signed-shortcut-lost
format: 2
title: HOF token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  name: HOFToken
  code: verified
  code_url: https://etherscan.io/address/0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7#code
  copies: 3
  family: 8bee8b7dfeb8c8337cea05cebff34ab4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly instead of signing permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  file: src/HOFToken.sol
  line: 76
  has: address signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover builtin
  for:
  - evidence-1
  - what
- id: owner-match
  source: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  file: src/HOFToken.sol
  line: 77
  has: signer == address(0) || signer != owner_
  says: permit accepts only a recovered address equal to the owner named in the call and not zero
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  file: src/HOFToken.sol
  line: 78
  has: allowance[owner_][spender] = value;
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: approve-fn
  source: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  file: src/HOFToken.sol
  line: 62
  has: allowance[msg.sender][spender] = amt;
  says: approve sets the caller's own allowance without any signature
  for:
  - action
  - evidence-2
  - what
- id: mint-deployer
  source: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  file: src/HOFToken.sol
  line: 32
  has: balanceOf[msg.sender] = MAX_SUPPLY;
  says: the constructor minted the whole supply to its deployer
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector is in the runtime code
  for:
  - justification
  - what
- id: supply-call
  call: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the full supply of one million tokens still exists at the block
  for:
  - evidence-3
  - what
- id: approve-call
  call: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a plain address can approve directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '9999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x95d0bee9'
  says: permit with a wrong signature reverts with PermitBadSignature at the block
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
- who: r-0xfed04513, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HOFToken: its permit recovers with the ecrecover builtin and requires the recovered address to
    equal the owner named in the call (a freshly signed permit succeeds at the block, so the signed path is open),
    with no ERC-1271 selector in the runtime code and the owner''s account never asked, so a holder whose account
    takes real code loses the signed path while direct approve, transfer and burn still work; an EIP-7702 delegation
    still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice; no fixed-gas
    angle (the builtin recovers with all gas) and no PQ-15 recheck (the signature is checked and used in the same
    call). Live: the full one-million supply still exists, minted entirely to the deployer at construction; who
    holds it besides the deployer is Transfer-log history the card does not claim. An oddity beside the notice:
    the nonce is spent while building the hash, so it bumps even on a bad signature, not rated. Author and refuter
    agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit matches only the owner named in the call via ecrecover (HOFToken.sol:76-77), no ERC-1271 in code, approve (line 62) still works \u2014 exactly PQ-19; no other finding covers this address."
  claims: "1d0354b62b3fd00304338500be5f9544a2bde0b96a216ab87cd843e397e01eb0"
related: []
---

## What happens

This token lets a holder set an allowance by an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. The whole one-million supply went to the deployer at construction and is still one million.

## Evidence

- [permit](https://repo.sourcify.dev/1/0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7) recovers the signature with ECDSA and accepts only the owner named in the call.
- [approve](https://repo.sourcify.dev/1/0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7) sets the caller's own allowance without any signature.
- [The constructor](https://repo.sourcify.dev/1/0xfed04513c0dfe1d67880ffd43bc2c2f498a5cdc7) minted the whole one-million supply to its deployer.

## Reviewer notes

### Mechanism

HOFToken.permit (lines 72-80) takes the owner, spender, value, deadline and (v, r, s). It requires an unexpired deadline (line 73), builds the EIP-712 struct hash with nonces[owner]++ and wraps it in the domain separator (lines 74-75), recovers the signer with the ecrecover builtin (line 76) and reverts unless the recovered address equals the owner named in the call and is not zero (line 77); a valid permit then sets allowance[owner][spender] and emits Approval (lines 78-79). The nonce is spent while building the hash, so it bumps even when the signature is bad (line 74). approve (lines 61-63) sets allowance[msg.sender][spender] with no signature; transfer, transferFrom and burn act for msg.sender the same way, and the contract has no owner, admin or pause. The recovery is the Solidity builtin, so it gets all remaining gas and nothing here fails by itself. The owner's account is never asked, so when an owner's account takes real code the recovery returns nothing, which cannot equal the non-zero owner, and permit reverts; an EIP-7702 delegation still recovers. At the block the token is live under the name Hooks On Fire (symbol HOF) with the full supply of one million, all minted to the deployer in the constructor (lines 30-36).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the recovered address with the owner (lines 76-77) and never calls the owner's account; no isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: permit calls the ecrecover builtin directly (line 76), so nothing fails here before a holder's account takes real code.
- Ruled out: another signed path: permit is the only function that recovers a signature; transfer, transferFrom, approve and burn act for msg.sender (lines 53-70).
- Ruled out: a signature another party holds and the contract checks later: permit checks and uses the signature in the same call (lines 76-78), so this is a notice, not a rated finding.
- Ruled out: an implementation that only proxies use: the code is standalone, deployed with its whole supply in its constructor, with no initialize function and no proxy pointing to it in the dossier's reads.
- Ruled out: a replay beside the notice: the dossier's tables hold no replay of a transaction against this token, so no sender-gas-limit finding is filed with it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
