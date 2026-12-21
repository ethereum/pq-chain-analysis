---
id: fusd-9f6714c3-signed-shortcut-lost
format: 2
title: FUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f6714c302ffe3c3bafaf2ccb44201ff64f6371c'
  name: FUSD
  code: verified
  code_url: https://etherscan.io/address/0xee4b73441ff5c83b3a45219ddbedfdfa78492147#code
  proxy_of: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  copies: 3
  family: 57c4e44c0252abc8c35bffa8d8a9ef33
  upgradeable: 'yes'
  admin: '0x29a48097055d6779e6832355680b7c7bf0d43c53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x9f6714c302ffe3c3bafaf2ccb44201ff64f6371c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ee4b73441ff5c83b3a45219ddbedfdfa78492147'
  says: the token at this address runs the code at 0xee4b...2147
  for:
  - what
- id: symbol
  call: '0x9f6714c302ffe3c3bafaf2ccb44201ff64f6371c'
  fn: symbol()(string)
  is: FUSD
  says: the token's symbol is FUSD
  for:
  - what
- id: supply
  call: '0x9f6714c302ffe3c3bafaf2ccb44201ff64f6371c'
  fn: totalSupply()(uint256)
  is: 950709708306665847150208
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  has: 805260015afa15611d9f57600051600160
  says: the code staticcalls the precompile at address 1 with all gas and reads one address back (ecrecover)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  has: 0c4e3198
  says: the code holds the invalid-signer revert selector permit uses when the recovered address differs
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: name
  source: '0xee4b73441ff5c83b3a45219ddbedfdfa78492147'
  file: contracts/fusd/FUSD.sol
  line: 22
  has: contract FUSD is IFUSD
  says: the implementation behind this proxy is the contract FUSD
  for:
  - name
- id: paused
  call: '0x9f6714c302ffe3c3bafaf2ccb44201ff64f6371c'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f6714c3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers the holder with ECDSA only, no ERC-1271
    in the source, direct approve stays open; corrected after a reviewer rejected a not-paused claim with no check
    (paused() check added).'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts unless signer==owner (FUSD.sol:425-428), no 1271 path; direct approve(msg.sender) at :211 stays open; not paused, supply nonzero."
  claims: "71ac7ed4b0030a0a380d19029f329b5de06e74cd05daf5be14b27726549f760d"
related: []
---

## What happens

The FUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [The token's code](https://etherscan.io/address/0xee4b73441ff5c83b3a45219ddbedfdfa78492147#code) has permit, recovers its signature with the ecrecover precompile and reverts unless the result is the owner.
- [The same code](https://etherscan.io/address/0xee4b73441ff5c83b3a45219ddbedfdfa78492147#code) has a direct approve and no ERC-1271 selector, so a signer's account is never asked.

## Reviewer notes

### Mechanism

The token (a proxy at this address, EIP-1967 slot read) runs the code at 0xee4b...2147. Its permit selector 0xd505accf is dispatched to a body that increments the owner's nonce, hashes an EIP-712 digest, recovers with OpenZeppelin-style tryRecover (a staticcall to address 1 forwarding all gas, preceded by the s-upper-bound check) and reverts with the 0x0c4e3198 error when the recovered address differs from the owner. No isValidSignature selector (0x1626ba7e or 0x20c13b0b) is in the code, so an owner with code is never asked. Judged from the bytecode checks of this card. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for it; a delegated account still recovers. approve (0x095ea7b3) sets the caller's own allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed-gas recovery (PQ-14): the recovery staticcall forwards all remaining gas (GAS opcode), no constant.
- Ruled out: an unused copy: totalSupply() at this address is nonzero and the token is not paused at the block; the dossier lists 16 calls in the 90 days to the block.
- Ruled out: other signed functions: no transferWithAuthorization or permit(bytes) selector is in the code.
- Ruled out: other gates: permit starts with a pause check (not paused at the block) and approve-type paths call a validateBanned(address) hook (selector 0xc65b021c) at an address not read here; these apply to direct approve as well as permit and are not part of this card's claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
