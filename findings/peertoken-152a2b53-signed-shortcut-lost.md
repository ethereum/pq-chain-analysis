---
id: peertoken-152a2b53-signed-shortcut-lost
format: 2
title: KEKE holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  name: PeerToken
  code: verified
  code_url: https://etherscan.io/address/0x152a2b53bf327f2c8757cb84b2b7572d625de3b0#code
  copies: 2
  family: f29c539dc2f6ac8b6259d131139e4820
  upgradeable: 'no'
  admin: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: symbol()(string)
  is: KEKE
  says: the token's symbol is KEKE
  for:
  - what
- id: supply
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: totalSupply()(uint256)
  is: 0
  says: no KEKE has been minted at this block
  for:
  - evidence-3
  - what
- id: minter
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: minter()(address)
  is: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
  says: the minter is the owner's address
  for:
  - what
- id: owner-nonce
  nonce: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
  min: 1
  says: 'the owner and minter has sent transactions: a live key'
  for:
  - what
- id: mint-ok
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  from: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
  says: a mint by the minter goes through
  data: '0x40c10f190000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  for:
  - evidence-3
  - what
- id: mint-other
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x5fb5729e'
  says: a mint by anyone else reverts with CallerNotMinter
  data: '0x40c10f190000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - what
- id: permit-fn
  selector: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-hash
  bytecode: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - what
- id: permit-ok
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0974caa5393cd63d33c31dcfc388ae61ec0f16d9c627171915bdca2cb7e017243acbb139ccd46041b868ec56d6afab873011ddf71bf752334bcff3aa95a80bcd'
  is: 0x
  says: permit accepts an EIP-712 signature made by the holder's own ECDSA key (private key 1, holder 0x7e5f...5bdf)
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  data: '0xd505accf0000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0974caa5393cd63d33c31dcfc388ae61ec0f16d9c627171915bdca2cb7e017243acbb139ccd46041b868ec56d6afab873011ddf71bf752334bcff3aa95a80bcd'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: deleg-hash
  bytecode: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code holds the Delegation type hash that delegateBySig signs
  for:
  - evidence-2
  - what
- id: approve-fn
  selector: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: approve(address,uint256)
  says: the code has a direct approve that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  fn: delegate(address)
  says: the code has a direct delegate that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name-src
  source: '0x152a2b53bf327f2c8757cb84b2b7572d625de3b0'
  file: src/PeerToken.sol
  line: 9
  has: contract PeerToken
  says: the verified source names the contract PeerToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-152a2b53, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts (contract.code): the card says ''Code: verified'', but this address''s code is unverified
    per the dossier (facts.verified false, no source); it should say bytecode, with the bytecode page as code_url.
    The mechanism, severity INFORMATIONAL, pattern PQ-19 and action all hold. (the card was edited after this answer)'
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Freaky KEKE token, verified as PeerToken (Blockscout matches the code through its bytecode database;
    Etherscan and Sourcify show none): permit and delegateBySig check ECDSA only, no ERC-1271; direct approve and
    delegate stay open. Supply is 0 but the live owner-minter can mint, so the path is dormant, not closed. PQ-19,
    INFORMATIONAL (re-rated from LOW), candidate. Corrections by the reader: the notes said the code was unverified,
    and the name is now the verified PeerToken with a source check (card checks); the refuter''s objection that
    the code is not verified was resolved the other way, by the Blockscout match.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/delegateBySig are ECDSA-only (OZ ERC20Permit/Votes, no 1271 selector), permit-ok/permit-wrong pass at block, direct approve/delegate exist; owner()=minter, supply 0"
  claims: "0665368c89ab2f54a43402c47dbaac544c88ef5f123daabbdb474c6e63b6e8b7"
related: []
---

## What happens

The KEKE token takes approvals and vote delegations by ECDSA signature or by direct call. No KEKE exists yet at this block; its owner, the minter, can mint. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x152a2b53bf327f2c8757cb84b2b7572d625de3b0#code) accepts the holder's ECDSA signature and refuses one recovered to another address; the code has no ERC-1271 selector.
- [delegateBySig and delegate](https://etherscan.io/address/0x152a2b53bf327f2c8757cb84b2b7572d625de3b0#code) are both in the code, beside a direct approve.
- [totalSupply](https://etherscan.io/address/0x152a2b53bf327f2c8757cb84b2b7572d625de3b0#readContract) is zero at this block, and a mint by the owner goes through.

## Reviewer notes

### Mechanism

Etherscan and Sourcify show no source, but Blockscout matches the code to verified source (PeerToken) through its bytecode database; the code carries the selectors and the error and type-hash constants of an OpenZeppelin 5 ERC20Permit and ERC20Votes token with an owner and a minter. permit builds the EIP-2612 digest and recovers its signer with one static call that forwards all gas; a valid signature by the holder passes (an eth_call of permit for the key-1 address succeeds), and the same signature for another owner reverts with ERC2612InvalidSigner(recovered, owner). delegateBySig carries the Delegation type hash and VotesExpiredSignature. approve(address,uint256) and delegate(address) take no signature. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permit and delegateBySig signatures are refused; a delegated account still recovers. totalSupply is 0 at the block: nobody holds KEKE, so the signed path has nothing to move until the minter (the owner, an account with no code and 67 transactions) mints; mint from any other address reverts with CallerNotMinter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the only static call in the code forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: the address is no proxy target named in the dossier, has its own name, symbol, domain separator and owner, and its owner can mint here.
- Ruled out: the other address running this code: the dossier lists no copy address; it is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
