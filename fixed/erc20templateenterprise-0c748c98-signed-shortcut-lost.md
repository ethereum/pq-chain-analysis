---
id: erc20templateenterprise-0c748c98-signed-shortcut-lost
format: 2
title: Gustatory Lobster Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only when its account takes real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  name: ERC20TemplateEnterprise
  project: ocean-protocol
  code: verified
  code_url: https://etherscan.io/address/0x3e85e7cb15880b6d4871092e74bf65ce03e8448d#code
  proxy_of: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  copies: 47
  family: c0a905d4b05a850646169d6086c9f948
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell datatoken holders whose accounts take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: team
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  line: 2
  has: Ocean Protocol contributors
  says: the verified source names Ocean Protocol as its authors
  for:
  - project
  - what
- id: clone
  code: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal proxy contract
  for:
  - evidence-3
  - what
- id: clone-prefix
  bytecode: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  has: 363d3d373d3d3d363d73
  says: the clone starts with the EIP-1167 minimal proxy prefix
  for:
  - evidence-3
  - what
- id: clone-target
  bytecode: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  has: 3e85e7cb15880b6d4871092e74bf65ce03e8448d
  says: the minimal proxy embeds the template address
  for:
  - evidence-3
  - what
- id: datatoken
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  lines:
  - 22
  - 24
  has: Used by the factory contract as a bytecode reference to
  says: the template source says the factory uses it to deploy new datatokens
  for:
  - what
- id: init
  call: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  fn: isInitialized()(bool)
  is: true
  says: the clone is initialized, so its permit is live
  for:
  - evidence-3
  - what
- id: erc721
  call: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  fn: getERC721Address()(address)
  is: '0x4fd13b6752a4168be362e4c67ad3018f39c5fd48'
  says: the token is bound to its parent data NFT contract
  for:
  - what
- id: name
  call: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  fn: name()(string)
  is: Gustatory Lobster Token
  says: the token's on-chain name is Gustatory Lobster Token
  for:
  - what
- id: supply
  call: '0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero supply at the block
  for:
  - what
- id: permit-fn
  selector: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the template code has the permit function
  for:
  - evidence-3
  - what
- id: approve-fn
  selector: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  fn: approve(address,uint256)
  says: the template code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  line: 845
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  line: 871
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  lines:
  - 872
  - 875
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: contracts/templates/ERC20TemplateEnterprise.sol
  line: 854
  has: 'require(deadline >= block.number, "ERC20DT: EXPIRED");'
  says: permit's only guard besides the signature is the deadline
  for:
  - notes
- id: approve-body
  source: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  has: 1626ba7e
  absent: true
  says: the template code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3e85e7cb15880b6d4871092e74bf65ce03e8448d'
  has: 20c13b0b
  absent: true
  says: the template code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: nft-owner
  call: '0x4fd13b6752a4168be362e4c67ad3018f39c5fd48'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x61015dA024bbf27b16E53934cF7A9Ab86e400d09'
  says: the parent data NFT token 1 has an owner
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
- who: r-0c748c98, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized Ocean ERC20TemplateEnterprise datatoken clone (template
    0x3e85e7cb) permit uses ECDSA against holder with no ERC-1271, direct approve stays open; zero supply at block,
    parent data NFT has owner; project ocean-protocol'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; initialized Ocean datatoken clone permit uses ecrecover against owner with no ERC-1271 selectors, approve is direct; zero supply at block; project ocean-protocol backed by source copyright line."
  claims: "ee647e979294176e59264c04f749c3a05768acb94b489525f5fd4299d7ca43fc"
related: []
---

## What happens

The Gustatory Lobster Token is an initialized Ocean datatoken that lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still sets the allowance. The token has zero supply.

## Evidence

- [permit](https://etherscan.io/address/0x3e85e7cb15880b6d4871092e74bf65ce03e8448d#code) sets an allowance only when the ECDSA signer equals the owner named in the call.
- [approve](https://etherscan.io/address/0x3e85e7cb15880b6d4871092e74bf65ce03e8448d#code) sets the caller's own allowance with no signature.
- [The clone](https://etherscan.io/address/0x0c748c98f58f9cd7636aee688f6caa397d7c0c7b) is initialized and runs this template code.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal proxy (EIP-1167) whose runtime embeds ERC20TemplateEnterprise at 0x3e85e7cb15880b6d4871092e74bf65ce03e8448d, so calls run that template's code in this clone's storage. The clone is initialized (isInitialized() is true), has name Gustatory Lobster Token and zero supply at the block. permit (ERC20TemplateEnterprise.sol, lines 845-877) requires deadline >= block.number (line 854), builds the EIP-712 digest with nonces[owner]++ (line 865), recovers the signer with ecrecover (line 871) and requires a non-zero recovered address equal to the owner named in the call (lines 872-875), then calls _approve(owner, spender, value) (line 876). There is no ERC-1271 branch on this path: neither isValidSignature selector is in the template's runtime code. approve (OpenZeppelin ERC20.sol, lines 136-140) sets the caller's own allowance directly, so the same act stays open to a holder whose account takes real code. DOMAIN_SEPARATOR is set in _initialize (lines 303-313), so permit is live once the clone is initialized. Other signed paths exist and are not part of this card: _checkProviderFee (lines 395-412), used by startOrder and reuseOrder, recovers a provider's fee quote and compares it with the provider address named in the call; orderExecuted (lines 1133-1166) recovers provider and consumer signatures and only emits an event.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the template's runtime code, and permit has no such branch.
- Ruled out: a rated issue: permit calls plain ecrecover with all the gas (no fixed gas), and the signature is checked in the same call that sets the allowance, so neither a fixed-gas failure nor a later re-check applies.
- Ruled out: a pause, cap or window on permit: the only guard besides the signature is the deadline, compared with the block number (line 854); the clone is initialized.
- Ruled out: the provider-fee check in _checkProviderFee (lines 395-412), called by startOrder and reuseOrder: it recovers a provider's fee quote and compares it with the provider address named in the call; that is a separate notice for providers, not folded in here.
- Ruled out: orderExecuted (lines 1133-1166): it recovers provider and consumer signatures and only emits an event; nothing moves on it.
- Ruled out: an uninitialized implementation: this row's address is an initialized datatoken clone, not the template itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
