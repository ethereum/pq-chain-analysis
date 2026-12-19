---
id: contract-b6ab24fd-fixed-signer
format: 2
title: This wallet's one signer cannot be replaced and must not take real code
status: candidate
severity: INFORMATIONAL
justification: The one key it accepts is set at initialization and never replaced, so a move to real code ends its
  signatures.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e#code
  copies: 211
  family: 24c3413714cbd0bc836632b921053a12
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the owner's account free of real code, or deploy a new wallet with a new key first.
evidence_level: bytecode
checks:
- id: sig-selector
  selector: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: isValidSignature(bytes,bytes)
  says: the wallet exposes the legacy ERC-1271 signature check
  for:
  - what
- id: no-final-1271
  bytecode: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector, isValidSignature(bytes32,bytes), is absent
  for:
  - notes
- id: sig-compare
  bytecode: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  has: 6002546001600160a01b03908116911614
  says: the code loads storage slot 2, masks it to an address and tests equality with the recovered address
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  has: 5afa
  says: the recovery is called with GAS and STATICCALL, so all gas is forwarded
  for:
  - notes
- id: key
  storage: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  slot: 2
  is: '0x000000000000000000000000199eae571986e645fdd8269e08c33af5b137305d'
  says: the stored key is 0x199eae571986e645fdd8269e08c33af5b137305d
  for:
  - evidence-2
  - justification
  - what
- id: key-code
  code: '0x199eae571986e645fdd8269e08c33af5b137305d'
  is: empty
  says: the stored key's account has no code, so a signature it makes is recovered
  for:
  - action
  - evidence-2
  - what
- id: key-nonce
  nonce: '0x199eae571986e645fdd8269e08c33af5b137305d'
  is: 13
  says: the key's account has sent 13 transactions
  for:
  - evidence-2
- id: sig-ok
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: isValidSignature(bytes,bytes)(bytes4)
  args:
  - 0x
  - '0x58c664c68680fda313164f6ce74653ade75319ce3b8a100cfadde32a078769396d46ba2cd4a62637b20f8602929bbf5b794dfa5663ad924b6ba0034ae41949341b'
  override:
    '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000064d6405c55621d99021fb8a0fd7589ef1d711314'
  is: '0x20c13b0b'
  says: a test key's signature returns the ERC-1271 magic value when that key is the one in slot 2
  for:
  - evidence-1
  - what
- id: sig-bad
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: isValidSignature(bytes,bytes)(bytes4)
  args:
  - 0x
  - '0x58c664c68680fda313164f6ce74653ade75319ce3b8a100cfadde32a078769396d46ba2cd4a62637b20f8602929bbf5b794dfa5663ad924b6ba0034ae41949341b'
  reverts_with: Invalid Signature
  says: the same signature reverts against the key in storage
  for:
  - evidence-1
  - what
- id: key-write
  bytecode: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  has: 8b600260006101000a8154816001600160a01b0302191690836001600160a01b031602179055
  says: the initializer writes its argument into storage slot 2
  for:
  - evidence-3
  - what
- id: init-guard
  bytecode: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  has: 60005460ff16156110b057600080fd
  says: the initializer reverts while slot 0's low byte is set
  for:
  - evidence-3
  - justification
  - what
- id: initialized
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: getInitialized()(bool)
  is: true
  says: the wallet is initialized
  for:
  - evidence-3
- id: reinit
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  data: '0xd688e8e5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the initializer selector reverts, so the key cannot be set a second time
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-add
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: addAuthorizedProxy(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x199eae571986e645fdd8269e08c33af5b137305d'
  is: true
  says: the stored key can add an authorized proxy, which can then make the wallet call anything
  for:
  - action
- id: stranger-add
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: addAuthorizedProxy(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: an account that is not the key cannot add a proxy
  for:
  - notes
- id: digest
  call: '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  fn: getMessageHash(bytes)(bytes32)
  args:
  - '0x1234'
  is: '0x71673d4d2351857bae7d51167bba34828f078a406138e2a9dab406390da2f528'
  says: the digest is the EIP-712 hash of the data under this wallet's own domain
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  is: 0
  says: the wallet holds no DAI at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6ab24fd, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 0xb6ab24fd (unverified, bytecode evidence) is an ERC-1271 wallet whose legacy isValidSignature (0x20c13b0b;
    the final selector is absent) accepts only one stored key, written by the one-shot initializer and by nothing
    else, so the old root issue is wrong: fixed-signer, PQ-17, INFORMATIONAL (was LOW), a candidate. The check ignores
    the signer''s code, so a key whose account takes real code stops counting; no live caller of isValidSignature
    is on record, and the card rests on the code path. Refuter agreed (20 checks re-ran); no corrections. Checked
    with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: only the one-shot initializer writes slot 2, so the key is fixed; the ERC-1271 check is the legacy selector only (0x20c13b0b, not 0x1626ba7e) and ignores the signer's code; the wallet holds nothing"
  claims: "e71d4d8a9fb98c7de8e1bb6c2403b4eb88978129e9fa13efb7bfb267840a16e6"
related: []
---

## What happens

The wallet's signature check recovers an ECDSA address and compares it with one stored key. That key is set at initialization and cannot be replaced; its account has no code, so the path is live. Under EIP-8151 it stops once that account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [The signature check](https://etherscan.io/address/0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e#code) recovers an ECDSA address and accepts it only when it equals the key in storage slot 2; any other signature reverts with Invalid Signature.
- [The stored key](https://etherscan.io/address/0x199eae571986e645fdd8269e08c33af5b137305d) is an account without code that has sent 13 transactions, so its signatures are recovered today.
- [The initializer](https://etherscan.io/address/0xb6ab24fd917bfe3b8734cee84abbc0c330295f7e#code) writes that key once and reverts on a second run, so no function replaces it.

## Reviewer notes

### Mechanism

The only signature check is the legacy ERC-1271 isValidSignature(bytes,bytes) (selector 0x20c13b0b; the final 0x1626ba7e selector is absent). It builds an EIP-712 digest keccak256(0x1901 || domainSeparator || keccak256(abi.encode(MSG_TYPEHASH, keccak256(data)))), with domainSeparator = keccak256(abi.encode(keccak256('EIP712Domain(address verifyingContract)'), address(this))) in slot 3, wraps it in the EIP-191 prefix '\x19Ethereum Signed Message:\n32', recovers with ecrecover (GAS STATICCALL, all gas forwarded) and requires the result to equal the address in slot 2, reverting 'Invalid Signature' otherwise; success returns 0x20c13b0b. Slot 2 is written at 0x1148 of the runtime code, inside the initializer (selector 0xd688e8e5), which reverts while slot 0's low byte (getInitialized) is 1. All nine SSTOREs were read: this is slot 2's only write; the rest write the authorizedProxies mapping (slot 1), the domain separator (slot 3), the registry (slot 0, upper bytes), the cash token (slot 4) and the initialized flag. Slot 2 holds 0x199eae571986e645fdd8269e08c33af5b137305d, an account with no code and 13 transactions sent.

### Checks

- Header facts: this address alone, at block 26,438,999; 211 addresses run this code.
- Ruled out: a call to the key's account asking it for a signature: the code never calls the signer; it only compares the recovered address with slot 2, and the final ERC-1271 selector is absent.
- Ruled out: a function that replaces the key: none; the initializer holds slot 2's only write and reverts once initialized (getInitialized true, selector 0xd688e8e5 reverts), so the key is fixed at deployment. The row's issue is rotation, so this card is filed as a fixed signer instead.
- Ruled out: a gas amount fixed below the new price: the recovery forwards all gas (GAS STATICCALL), so nothing here fails on activation day with nobody migrating.
- Ruled out: a second recovery site: the scan finds one recovery, and the runtime code has one call that recovers a signer.
- Ruled out: funds locked by this: the key can add an authorized proxy (owner-gated; a stranger's call reverts), and a proxy calls executeTransaction to make the wallet move its own funds, so the signature is not the only path to the money.
- Ruled out: value: the wallet holds 0 ETH and 0 DAI at the block; nothing priced is at stake, which is why the rating does not rest on it.
- Ruled out: on-chain reliance on the signature: the registry this wallet registers with carries neither ERC-1271 selector, so it does not ask the wallet for a signature.
- Ruled out: other copies: 211 addresses run this code; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
