---
id: contract-2155877d-signed-shortcut-lost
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
  address: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  project: stasis
  code: verified
  code_url: https://etherscan.io/address/0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d#code
  proxy_of: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  copies: 5
  family: bad024f0b218da942bfcba9e10f9c1f8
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
- id: delegate
  storage: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  slot: '0xc'
  is: '0x000000000000000000000000764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  says: the delegate slot holds the logic contract 0x764af5cc at the block
  for:
  - evidence-2
  - justification
  - proxy_of
  - what
- id: dispatch
  bytecode: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  has: 5b600c54600090819081908190600160a060020a03161515610154573415610e5657
  says: the delegatedTransfer entry reads slot 12 and jumps to the delegatecall path when it is set
  for:
  - evidence-2
  - justification
  - proxy_of
  - what
- id: dcall
  bytecode: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  has: 5b600254600c5460405136600082376000813683855af4
  says: the shared path delegatecalls the address in slot 12 with the calldata and all gas
  for:
  - evidence-2
  - proxy_of
  - what
- id: selector
  selector: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  fn: delegatedTransfer(address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes delegatedTransfer
  for:
  - notes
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
  storage: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: transfers are not frozen at the block
  for:
  - what
- id: setdel
  bytecode: '0x2155877da05c52368b830bfd56e96405a2668d8b'
  has: 5b60025433600160a060020a039081169116146111cb57600080fd5b600c54
  says: setDelegate requires the caller to be the owner in slot 2 and then rewrites slot 12
  for:
  - admin
  - upgradeable
- id: owner
  storage: '0x2155877da05c52368b830bfd56e96405a2668d8b'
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
- id: team
  source: '0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d'
  file: EURSToken.sol
  lines:
  - 4
  - 5
  has: 'Contact: <tech@stasis.net>'
  says: the verified logic names STASIS (STSS (Malta) Limited) as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-2155877d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STASIS EURS token (unverified proxy): delegatedTransfer delegatecalls the logic in slot 12 (0x764af5cc,
    verified), which recovers the holder with ecrecover (EURSToken.sol 187-210), no ERC-1271, and debits the holder;
    transfer (lines 100-113) is the direct path and transfers are not frozen. proxy_of, upgradeable and admin (owner
    a live 2-of-3 Safe) backed by checks. Re-rated LOW to INFORMATIONAL, PQ-19; no amount (holder balances exceed
    totalSupply); no claim of current use. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegatedTransfer delegatecalls logic 0x764af5cc: ecrecover of holder (EURSToken.sol 187-210), no 1271; transfer direct; state stated: transfers not frozen"
  claims: "3700f02b6af717c88b472bd59f10392159bf1c8828444bd66047e6ca60eb4bd1"
related: []
---

## What happens

This STASIS EURS token hands delegatedTransfer to its delegate logic, which moves a holder's tokens for a relayer on the holder's ECDSA signature; transfers are not frozen at the block. A holder whose account takes real code loses that path and keeps transfer; an EIP-7702 delegation keeps signing.

## Evidence

- [delegatedTransfer](https://etherscan.io/address/0x764af5cc46d9c0c1e42c4978cfb4529dcfebb13d#code) recovers the sender with ecrecover and debits that address's own balance.
- The token's [code](https://etherscan.io/address/0x2155877da05c52368b830bfd56e96405a2668d8b#code) passes delegatedTransfer by delegatecall to that logic contract, set as its delegate.

## Reviewer notes

### Mechanism

The code at this address is unverified. Its delegatedTransfer entry (selector 0xc97e8480, offset 0xe30) reads slot 12 and, when it is set, jumps to the shared path at 0x154, which copies the calldata and delegatecalls the address in slot 12 with all remaining gas. Slot 12 holds 0x764af5cc, the verified EURSToken logic, at the block. There delegatedTransfer returns false if transfers are frozen (slot 5 is 0), recovers _from with ecrecover over this address, the caller, the recipient, the amount, the fee and the nonce (lines 187-191), rejects the zero address, requires the signer's stored nonce, checks the blacklist flags, then debits accounts[_from] and credits the recipient and the relayer's fee (lines 202-212). transfer (lines 100-112) moves the caller's own balance with no signature, so the same act stays open by a direct call. setDelegate (offset 0x11b0) requires the caller to be the owner in slot 2, a contract at 0x43880b97 (a Safe proxy by its code), and rewrites slot 12.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-first path for signers with code: delegatedTransfer calls ecrecover directly and nothing else (logic lines 187-195).
- Ruled out: a fixed gas amount: the delegatecall forwards all gas (GAS before DELEGATECALL at offset 0x169) and the logic's ecrecover takes no gas argument, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and relies on later: delegatedTransfer checks and spends the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: the address's own non-delegated delegatedTransfer code: it runs only when slot 12 is zero, and slot 12 is set at the block.
- Ruled out: other copies of this code (the family counts 5 addresses, one of them 0x5d89cd6f, filed on its own): this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
