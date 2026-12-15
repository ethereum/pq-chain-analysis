---
id: zcnytoken-c9475b63-signed-shortcut-lost
format: 2
title: ZCNY Token holders whose accounts take real code lose signed transfers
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
  address: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  name: ZCNYToken
  code: verified
  code_url: https://etherscan.io/address/0xc9475b6326bc9a5c4cf323927ae9818491cc528d#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xc9ad62f26aa7f79c095281cab10446ec9bc7a5e5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and relayers that delegatedTransfer stops for accounts with real code; those holders send with
  transfer instead.
evidence_level: source
checks:
- id: ecr
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  lines:
  - 511
  - 522
  has: address _from = ecrecover (
  says: delegatedTransfer recovers the sender with ecrecover and requires that sender's nonce, with no ERC-1271
    path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  line: 522
  has: if (_nonce != nonces [_from]) return false;
  says: the signed nonce must equal the recovered signer's stored nonce
  for:
  - evidence-1
- id: debit
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  line: 544
  has: accounts [_from] = balance;
  says: delegatedTransfer debits the recovered signer's own balance
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  lines:
  - 415
  - 435
  has: require (AbstractToken.transfer (_to, _value));
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: frozen
  storage: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: transfers are not frozen at the block
  for:
  - what
- id: nodelegate
  storage: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no delegate is set, so the contract's own code runs
  for:
  - what
- id: supply
  call: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  fn: totalSupply()(uint256)
  args: []
  is: '400000000'
  says: the token has a supply of 4,000,000.00 ZCNY (2 decimals) at the block
  for:
  - what
- id: ownerbal
  call: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9ad62f26aa7f79c095281cab10446ec9bc7a5e5'
  is: '200002500'
  says: the owner holds 2,000,025.00 ZCNY
  for:
  - notes
- id: no-1271
  bytecode: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setdelegate
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  lines:
  - 749
  - 756
  has: delegate = _delegate;
  says: the owner can point every delegatable function at new code with setDelegate
  for:
  - upgradeable
- id: owner
  storage: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  slot: '0x2'
  is: '0x000000000000000000000000c9ad62f26aa7f79c095281cab10446ec9bc7a5e5'
  says: the owner at the block is 0xc9ad62f2
  for:
  - admin
  - upgradeable
- id: ownercode
  code: '0xc9ad62f26aa7f79c095281cab10446ec9bc7a5e5'
  is: empty
  says: the owner is an account with no code
  for:
  - admin
  - upgradeable
- id: ownernonce
  nonce: '0xc9ad62f26aa7f79c095281cab10446ec9bc7a5e5'
  is: 44
  says: the owner has sent 44 transactions
  for:
  - notes
- id: contractname
  source: '0xc9475b6326bc9a5c4cf323927ae9818491cc528d'
  file: ZCNYToken.sol
  line: 258
  has: contract ZCNYToken is AbstractToken {
  says: the verified contract is ZCNYToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c9475b63, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): ZCNYToken delegatedTransfer ECDSA-only, transfer
    is the direct twin; 4,000,000 ZCNY, not frozen, owner live; upgradeable via owner''s setDelegate. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: delegatedTransfer (ZCNYToken.sol:511-555) uses ecrecover with no ERC-1271 and debits accounts[_from]; transfer (415-435) does the same act directly; frozen (slot 5) and delegate (slot 12) are 0, so the path is live."
  claims: "640268c25eb8e360702869855174e22db4575c6db8091041b8db70b6afed920a"
related: []
---

## What happens

This token lets a relayer move a holder's tokens with delegatedTransfer, which recovers the holder from an ECDSA signature; at the block transfers are open and 4,000,000.00 ZCNY exist. A holder whose account takes real code loses that path and keeps transfer; an EIP-7702 delegation keeps signing.

## Evidence

- [delegatedTransfer](https://etherscan.io/address/0xc9475b6326bc9a5c4cf323927ae9818491cc528d#code) recovers the sender with ecrecover, requires that sender's nonce and debits its own balance.
- [transfer](https://etherscan.io/address/0xc9475b6326bc9a5c4cf323927ae9818491cc528d#code) moves the caller's own tokens without a signature.

## Reviewer notes

### Mechanism

Every public function carries the delegatable modifier: when the delegate slot (slot 12) is set, the call is delegated there; it is zero at the block, so this contract's own code runs. delegatedTransfer (lines 511-555) returns false if transfers are frozen (slot 5 is 0), recovers _from with ecrecover over this address, the caller, the recipient, the amount, the relayer fee and the nonce, requires the signer's stored nonce, checks the blacklist flags, then debits accounts[_from] and credits the recipient, the fee collector and the relayer. There is no ERC-1271 path, so under EIP-8151 a holder whose account has real code recovers nothing usable. transfer (lines 415-435) moves the caller's own balance without a signature. The owner, an account with no code that has sent 44 transactions, can mint (createTokens), freeze, set flags and point the contract at new code with setDelegate. The supply is 4,000,000.00 ZCNY, of which the owner holds 2,000,025.00.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code, and delegatedTransfer calls ecrecover directly (line 517).
- Ruled out: a fixed gas amount: ecrecover is called with Solidity's builtin, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and relies on later: delegatedTransfer checks and uses the signature in the same call.
- Ruled out: a dormant or closed path: transfers are not frozen and no delegate is set at the block; the token has a supply of 4,000,000.00 ZCNY.
- Ruled out: an implementation used only by proxies: this address keeps its own balances and supply and is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
