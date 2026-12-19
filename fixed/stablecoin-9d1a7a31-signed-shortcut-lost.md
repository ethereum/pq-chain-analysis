---
id: stablecoin-9d1a7a31-signed-shortcut-lost
format: 2
title: EURI holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder who moves to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code
  proxy_of: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe0c6d43e59ef5c56339214e1ddc9f869805d82ec'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that move their accounts to real code to set allowances with approve, since their permit signatures
  stop counting.
evidence_level: source
checks:
- id: permit
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  fn: totalSupply()(uint256)
  is: '25539092810000000000000000'
  says: about 25.5 million EURI (18 decimals) are held by users
  for:
  - what
  - whose
- id: unpaused
  call: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: symbol
  call: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  fn: symbol()(string)
  is: EURI
  says: the token's symbol is EURI
  for:
  - what
- id: forwarder
  call: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  fn: trustedForwarder()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no trusted forwarder is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d1a7a31, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The EURI token proxy (not paused, about 25.5M EURI, no trusted forwarder set): permit accepts
    only a recovered ECDSA signer, with no ERC-1271 selector; approve stays open. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recover()==owner with no ERC-1271 path (draft-ERC20PermitUpgradeable.sol:71-72), approve uses _msgSender (ERC20Upgradeable.sol:141-145); Stablecoin.sol overrides neither"
  claims: "837f3e0f25c95f53046a2e2cfe303dd792c03bac92abd780cabd51cc5e75f4cd"
related: []
---

## What happens

The EURI token, about 25.5 million units in supply and not paused, lets a holder approve a spender with an ECDSA-signed permit. A holder whose account moves to real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code) sets the caller's allowance without any signature.

## Reviewer notes

### Mechanism

The proxy delegates to the Stablecoin implementation, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 56-75) builds the EIP-712 hash, calls ECDSAUpgradeable.recover and requires the result to equal owner, then calls _approve. Under EIP-8151 recover returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable lines 141-145) and increaseAllowance take the caller via _msgSender and need no signature. The trusted forwarder for ERC-2771 relayed calls is unset (zero) at the block, so no relayed path is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 71-72), and no isValidSignature appears in the sources.
- Ruled out: a pause closing the path: paused() is false at the block.
- Ruled out: a relayed-call path via ERC-2771: trustedForwarder() is the zero address at the block; the owner can set one with setTrustForwarder, which uses no ECDSA here.
- Ruled out: a rated issue: nothing breaks unless a holder moves its own account to real code; the token checks no signature another party already holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
