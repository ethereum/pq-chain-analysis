---
id: escrow-e419f17d-rotate-signer-before-migrating
format: 2
title: Escrow settlements signed by its operator stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator moves to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe419f17d931fd5de4cde4874b1326fe76b7eee17'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5#code
  proxy_of: '0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new signing key before the operator account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5'
  file: contracts/Escrow.sol
  line: 85
  has: address signer = ECDSA.recover(digest, signature);
  says: the deal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5'
  file: contracts/Escrow.sol
  line: 86
  has: return hasRole(OPERATOR_ROLE, signer);
  says: the recovered signer must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: settle-req
  source: '0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5'
  file: contracts/Escrow.sol
  line: 116
  has: require(verifyOperatorSignature(deal, signature), "Invalid operator signature");
  says: settle reverts without a valid operator signature
  for:
  - evidence-1
  - what
- id: grant
  source: '0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the holder of a role's admin role can grant that role to any account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0xe419f17d931fd5de4cde4874b1326fe76b7eee17'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-holds
  call: '0xe419f17d931fd5de4cde4874b1326fe76b7eee17'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xe7f76c6d23b889a9cac5c2bebf54988dd9ee3093'
  is: true
  says: 0xe7f7...3093 holds the operator role at the block
  for:
  - evidence-2
  - what
- id: admin-holds
  call: '0xe419f17d931fd5de4cde4874b1326fe76b7eee17'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe7f76c6d23b889a9cac5c2bebf54988dd9ee3093'
  is: true
  says: 0xe7f7...3093 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-eoa
  code: '0xe7f76c6d23b889a9cac5c2bebf54988dd9ee3093'
  is: empty
  says: the operator account has no code and no delegation at the block
  for:
  - what
- id: key-live
  nonce: '0xe7f76c6d23b889a9cac5c2bebf54988dd9ee3093'
  is: 23
  says: the operator account has sent 23 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the Escrow proxy settles a deal only on an ECDSA signature
    from an operator-role holder; the holder found, a plain account, also holds the admin role and can grant the
    role to another key; withdraw and operatorCancel are direct calls. Correction from the refuter''s unsure answer:
    not all role holders could be listed, so the card now speaks of the settlements this operator signs, not of
    all settlements.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: settle requires an ECDSA signature from an operator-role holder (lines 85-86, 116); the operator found has no code and holds the admin role, which can grant the operator role to another key. The card speaks only of the settlements this operator signs. A PQ-17 notice at INFORMATIONAL."
  claims: "a78b925dead862fff81c74ab0bc9d0489c60a23ea6b9751bceac02345dd8d1e1"
related: []
---

## What happens

This escrow settles a deal only with an ECDSA signature from a holder of its operator role; the holder found is a plain account that is also admin. If it moves to real code, the settlements it signs stop until the admin grants the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5f0e9b7596ec9d6fd2f1f8c27ebfaeae33699be5#code) recovers the deal signature with ECDSA and requires its signer to hold the operator role.
- The [operator](https://etherscan.io/address/0xe7f76c6d23b889a9cac5c2bebf54988dd9ee3093) holds the admin role, which can grant the operator role to another key.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running Escrow (UUPS, upgrade gated by DEFAULT_ADMIN_ROLE), initialized at block 22,901,144 with admin and operator both 0xe7f7...3093. settle builds a Deal with the caller as seller, hashes it as an eth_sign message, recovers it with ECDSA.recover (lines 84-86) and requires the signer to hold OPERATOR_ROLE (line 116); it then pulls the seller's token to the recipient and pays the seller from the escrow. Under EIP-8151 a recovery of an operator with real code returns nothing, so settle reverts. OPERATOR_ROLE's admin role is DEFAULT_ADMIN_ROLE; grantRole (AccessControlUpgradeable line 143) lets its holder add a new operator by a direct call, which works whatever code the admin's account has. withdraw and operatorCancel are gated by msg.sender holding OPERATOR_ROLE (lines 131, 145), not by a signature, so they keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: verifyOperatorSignature has none (lines 84-86).
- Ruled out: a signature another party relies on later (PQ-15): the operator signature is checked in the same settle call that uses it, like a quote.
- Ruled out: a direct path for the same act: withdraw and operatorCancel pay a user from the escrow but do not pull the seller's token, so they do not replace settle.
- Ruled out: unused implementation: this address is the proxy, initialized (Initializable slot 1) with roles granted in its creation transaction 0xd31c8175...bedad.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
