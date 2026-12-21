---
id: druzhba-3913cae6-rotate-signer-before-migrating
format: 2
title: Druzhba escrow's deal signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  name: Druzhba
  code: verified
  code_url: https://etherscan.io/address/0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  line: 73
  has: address dealSigner = ECDSA.recover(_hash, signature);
  says: the deal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  line: 74
  has: require(hasRole(SIGNER_ROLE, dealSigner), "Invalid signer or signature");
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  lines:
  - 102
  - 103
  has: onlyBuyer(deal) isProperlySigned(deal, deadline, signature)
  says: a buyer accepts a deal only with the signer's signature
  for:
  - evidence-1
  - what
- id: start
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  lines:
  - 112
  - 113
  has: onlySeller(deal) isProperlySigned(deal, deadline, signature)
  says: a seller starts a deal only with the signer's signature
  for:
  - evidence-1
  - what
- id: startacc
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  line: 125
  has: isValidStateTransfer(deal, DealState.ACCEPTED_BUYER, DealState.START)
  says: the unsigned start needs a deal already accepted by signature
  for:
  - what
- id: grant
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/AccessControl.sol
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin grants it to a new account
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5995da46eb29af756f713abfe3e53000a477dfa8'
  is: 'true'
  says: 0x5995...dfa8 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x5995da46eb29af756f713abfe3e53000a477dfa8'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: signer
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x3d390840bce10ae38fef6e877954a14f88a76559'
  is: 'true'
  says: 0x3d39...6559 holds the signer role at the block
  for:
  - what
- id: signercode
  code: '0x3d390840bce10ae38fef6e877954a14f88a76559'
  is: empty
  says: the signer key has no code yet
  for:
  - what
- id: claim
  source: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  file: contracts/Druzhba.sol
  line: 171
  has: function claim(address token) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin collects the fees
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  is: '1030000'
  says: USDC held
  for:
  - whose
- id: usdcfee
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: fees(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '1030000'
  says: all USDC held is uncollected fees
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  is: '21000'
  says: USDT held
  for:
  - whose
- id: usdtfee
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: fees(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '21000'
  says: all USDT held is uncollected fees
  for:
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  is: '20000000000000000'
  says: DAI held
  for:
  - whose
- id: daifee
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: fees(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '20000000000000000'
  says: all DAI held is uncollected fees
  for:
  - whose
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  is: '200'
  says: WBTC held
  for:
  - whose
- id: wbtcfee
  call: '0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc'
  fn: fees(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '200'
  says: all WBTC held is uncollected fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3913cae6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): Druzhba escrow opens deals only with an ECDSA signature
    from a SIGNER_ROLE key (no code); the live default admin can grant and revoke the role. Token balances equal
    the operator''s uncollected fees. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a role-gated ECDSA signer that a live admin can replace: a PQ-17 notice at INFORMATIONAL."
  claims: "28b98aba3518691d0856a6d00832f38c1e782a2bfee6ba8b4643ea7a6c291244"
related: []
---

## What happens

Druzhba is a token escrow for deals between a buyer and a seller; a new deal starts only with an ECDSA signature from a holder of its signer role. If that key's account takes real code, new deals cannot start; an EIP-7702 delegation keeps working. Deals already open need no signature.

## Evidence

- [isProperlySigned](https://etherscan.io/address/0x3913cae67ec27b1ff260c7a6c64d00f53627f5dc#code) recovers the deal signature with ECDSA and requires the signer role; both ways to open a deal use it.
- The [admin](https://etherscan.io/address/0x5995da46eb29af756f713abfe3e53000a477dfa8) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

acceptDealBuyer and startDealSeller (lines 102-122) both run the isProperlySigned modifier (lines 67-78), which recovers the EIP-712 AcceptDeal hash with OpenZeppelin ECDSA.recover (plain ecrecover) and requires hasRole(SIGNER_ROLE, signer). startAcceptedDealSeller (line 125) only moves a deal already accepted by signature, so no unsigned path opens a deal. Deals already open (cancel, complete, clear, dispute, arbiter functions) and the admin's fee claim use msg.sender only and keep working. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held at the block by the deployer 0x5995...dfa8, an account without code (nonce 73), which can grantRole and revokeRole (AccessControl.sol lines 130-145). The constructor's signer 0x3d39...6559 still holds the role, has no code and has never sent a transaction (nonce 0). Each of DAI, USDT, USDC and WBTC held equals fees[token], uncollected fees the admin can claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.sol only calls ecrecover (line 169) and Druzhba has no isValidSignature call.
- Ruled out: a direct path to open a deal without a signature: startAcceptedDealSeller needs the ACCEPTED_BUYER state, which only acceptDealBuyer sets after the signature check.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover and no signature held by another party is rechecked later; a deal already opened needs no signature.
- Ruled out: 0x52f22abc50f07388b9aac8d18111c6e179c081c6, recovered in 2022 transactions, holds no signer role at the block.
- Ruled out: The token amounts read cover DAI, USDT, USDC and WBTC only; the explorer lists more tokens (one ERC-20 and three NFTs), not read here, so the card does not say the contract holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
