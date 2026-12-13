---
id: eurstoken-5d89cd6f-signed-shortcut-lost
format: 2
title: EURS holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed, relayed transfer is lost for holders with real code; transfer still moves the same
  tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  name: EURSToken
  project: stasis
  code: verified
  code_url: https://etherscan.io/address/0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d#code
  proxy_of: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  copies: 2
  family: 42e3e66f24ed46b440e3bbca5fc276c5
  upgradeable: 'yes'
  admin: '0x43880b97e1bf200b068da165cb8f5faade232933'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and relayers that delegatedTransfer stops for accounts with real code; those holders send with
  transfer instead.
evidence_level: source
checks:
- id: deleg
  source: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  file: EURSToken.sol
  line: 341
  has: let result := delegatecall (gas, oldDelegate, buffer, calldatasize, buffer, 0)
  says: the token's delegatable functions run the delegate's code with all gas
  for:
  - evidence-2
  - proxy_of
  - what
- id: delegate
  storage: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  slot: '0xc'
  is: '0x000000000000000000000000764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  says: the delegate slot holds the logic contract 0x764af5cc at the block
  for:
  - evidence-2
  - proxy_of
  - what
- id: ecr
  source: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  file: EURSToken.sol
  lines:
  - 187
  - 195
  has: address _from = ecrecover (
  says: delegatedTransfer recovers the sender with ecrecover and requires that sender's nonce, with no ERC-1271
    path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  file: EURSToken.sol
  line: 210
  has: accounts [_from] = balance;
  says: delegatedTransfer debits the recovered signer's own balance
  for:
  - evidence-1
  - what
  - whose
- id: transfer
  source: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  file: EURSToken.sol
  lines:
  - 100
  - 109
  has: require (AbstractToken.transfer (_to, _value));
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
- id: frozen
  storage: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: transfers are not frozen at the block
  for:
  - what
- id: setdelegate
  source: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  file: EURSToken.sol
  lines:
  - 775
  - 779
  has: delegate = _delegate;
  says: the owner can replace the delegate code with setDelegate
  for:
  - upgradeable
- id: owner
  storage: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  slot: '0x2'
  is: '0x00000000000000000000000043880b97e1bf200b068da165cb8f5faade232933'
  says: the owner at the block is 0x43880b97
  for:
  - admin
  - upgradeable
- id: ownercode
  code: '0x43880b97e1bf200b068da165cb8f5faade232933'
  is: contract
  says: the owner is a contract
  for:
  - admin
- id: supply
  call: '0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c'
  fn: totalSupply()(uint256)
  args: []
  is: '100022000000'
  says: the token has a supply of 1,000,220,000.00 EURS at the block
  for:
  - notes
- id: team
  source: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  file: EURSToken.sol
  lines:
  - 4
  - 5
  has: 'Contact: <tech@stasis.net>'
  says: the verified source names STASIS (STSS (Malta) Limited) as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d89cd6f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EURS token proxy: delegatedTransfer recovers the holder by ecrecover, transfer stays; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. EURS token proxy: delegatedTransfer recovers the holder by ecrecover, transfer stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "514976086ddbe37f4e40df03f42f74436a3ad8cd5d21561323c1f857418f54e5"
related: []
---

## What happens

This EURS token lets a relayer move a holder's tokens with delegatedTransfer, which recovers the holder from an ECDSA signature; transfers are not frozen at the block. A holder whose account takes real code loses that path and keeps transfer; an EIP-7702 delegation keeps signing.

## Evidence

- [delegatedTransfer](https://etherscan.io/address/0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d#code) recovers the sender with ecrecover and debits that address's own balance.
- The token's [code](https://etherscan.io/address/0x5d89cd6f9cf66ab82513b396a46c0c812af89b5c#code) hands delegatedTransfer to that logic contract, set as its delegate.

## Reviewer notes

### Mechanism

The token at this address runs every delegatable function, delegatedTransfer included, through a delegatecall to the address in its delegate slot (slot 12), which holds 0x764af5cc at the block. In that logic, delegatedTransfer returns false if transfers are frozen (slot 5 is 0 at the block, so they are not), recovers _from with ecrecover over this address, the caller, the recipient, the amount, the fee and the nonce, rejects the zero address, requires the signer's stored nonce, checks the blacklist flags, and then debits accounts[_from] and credits the recipient and the relayer's fee. There is no ERC-1271 path and no signature library: under EIP-8151 a holder whose account has real code recovers nothing usable. transfer moves the caller's own balance without a signature, so the same act stays open by a direct call. The owner (a contract at 0x43880b97) can freeze transfers, blacklist addresses and replace the delegate with setDelegate.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first check for signers with code: delegatedTransfer calls ecrecover directly and nothing else (logic lines 187-195); no OpenZeppelin or Solady signature checker is used.
- Ruled out: a fixed gas amount: the proxy forwards all gas to the delegate (delegatecall with gas, line 341) and ecrecover is called without a gas argument, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and relies on later: delegatedTransfer checks and uses the signature in the same call, so this is not a rated finding.
- Ruled out: a dormant path: transfers are not frozen (slot 5 is 0) and the delegate slot points to the verified logic at the block.
- Ruled out: an implementation only used by proxies: this address has its own supply of 1,000,220,000.00 EURS at the block, so it is in use as a token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
