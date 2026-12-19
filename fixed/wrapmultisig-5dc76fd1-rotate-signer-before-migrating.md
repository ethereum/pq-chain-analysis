---
id: wrapmultisig-5dc76fd1-rotate-signer-before-migrating
format: 2
title: Wrap multisig owners must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; the administrator Safe can swap owners first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  name: WrapMultisig
  code: verified
  code_url: https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 423216
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner from the administrator Safe before its account takes real code; re-sign
  its unsubmitted releases.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  line: 244
  has: currentOwner = dataHash.toEthSignedMessageHash().recover(v, r, s);
  says: each signature is recovered with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 245
  - 250
  has: owners[currentOwner] != address(0) &&
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: loop
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 230
  - 242
  has: for (i = 0; i < _threshold; i++) {
  says: threshold signatures are checked, and the call reverts if any is not an owner's
  for:
  - evidence-1
  - what
- id: exec
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 151
  - 170
  has: _checkSignatures(txHash, signatures);
  says: execTransaction runs a call from the multisig only after the owner signatures pass
  for:
  - evidence-1
  - what
- id: wrap
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  line: 88
  has: _erc20SafeTransferFrom(token, msg.sender, address(this), amount);
  says: wrapERC20 takes the caller's tokens into the multisig, to be wrapped on Tezos
  for:
  - evidence-3
  - whose
- id: swap
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/base/WrapManager.sol
  lines:
  - 112
  - 138
  has: function swapOwner(
  says: swapOwner replaces an owner, behind the authorized modifier
  for:
  - action
  - evidence-2
  - justification
- id: auth
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/base/WrapManager.sol
  lines:
  - 18
  - 24
  has: msg.sender == administrator,
  says: authorized lets only the administrator call the owner setters
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getOwners()(address[])
  is:
  - '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  - '0x33e466b17e81f4103d54db6a6f040c3fbfdf1400'
  - '0x969cb2ac17a6a0c16157df84ec727a8585e6da73'
  - '0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a'
  - '0x09a048bb740f946c0da213bb976f803b35438409'
  says: the multisig has five owners
  for:
  - action
  - evidence-1
  - what
- id: threshold
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - what
- id: admin
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  fn: getAdministrator()(address)
  is: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  says: the administrator is 0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698
  for:
  - action
  - evidence-2
  - justification
- id: safever
  call: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  fn: VERSION()(string)
  is: 1.1.1
  says: the administrator is a Safe, version 1.1.1
  for:
  - notes
- id: safeowners
  call: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  fn: getOwners()(address[])
  is:
  - '0xfadaa204aaee4e4b99f371b968342ad1111f2512'
  - '0x45be33bfd6fc8d4448b7fa603db753a5f69a29f3'
  - '0x91d456f83f4a117b07866fdedc29306f7e974e15'
  - '0xc49b4d9fdc787252a16d06256aea0eb765270a8a'
  - '0x0c2845093bc80f919e504c7bfe6fce8489c33823'
  - '0x30a8226706a6a8ab83c271d998c4d3f51e82ba51'
  says: the administrator Safe has six owners
  for:
  - evidence-2
- id: safethr
  call: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  fn: getThreshold()(uint256)
  is: '4'
  says: the administrator Safe needs four of its six owners
  for:
  - evidence-2
- id: safenonce
  call: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  fn: nonce()(uint256)
  is: '39'
  says: the administrator Safe's nonce() is 39
  for:
  - evidence-2
- id: adminswap
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  data: '0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d601092432ab4611995e9163c7b2995bc15e28a300000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'
  is: 0x
  says: swapOwner called by the administrator Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownerswap
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  data: '0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d601092432ab4611995e9163c7b2995bc15e28a300000000000000000000000000000000000000000000000000000000000000aa'
  from: '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  reverts_with: 'WRAP: METHOD_CAN_ONLY_BE_CALLED_BY_ADMINISTRATOR'
  says: an owner calling swapOwner itself is refused
  for:
  - evidence-2
- id: direct
  call: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  data: '0x45426b9b0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b7265766965772d746573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  reverts_with: 'WRAP: SIGNATURES_DATA_TOO_SHORT'
  says: an owner calling execTransaction without signatures is refused
  for:
  - evidence-1
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  is: '271969806'
  says: the multisig holds 2.71969806 WBTC
  for:
  - evidence-3
  - whose
- id: last
  tx: '0xecff20142c2b98bb8858d75484e8537c1386ec4963c3e830532f390be4d01e82'
  to: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  ok: true
  says: an execTransaction in block 23,200,250 succeeded
  for:
  - evidence-3
  - what
- id: lastlog
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23199000
  to: 23200999
  count: 1
  says: the multisig emitted ExecutionSuccess once in blocks 23,199,000 to 23,200,999
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: c1
  code: '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  is: empty
  says: owner 0xd601092432ab4611995e9163c7b2995bc15e28a3 has no code
  for:
  - evidence-1
  - justification
- id: n1
  nonce: '0xd601092432ab4611995e9163c7b2995bc15e28a3'
  is: 0
  says: owner 0xd601092432ab4611995e9163c7b2995bc15e28a3 has nonce 0
  for:
  - notes
- id: c2
  code: '0x33e466b17e81f4103d54db6a6f040c3fbfdf1400'
  is: empty
  says: owner 0x33e466b17e81f4103d54db6a6f040c3fbfdf1400 has no code
  for:
  - evidence-1
  - justification
- id: n2
  nonce: '0x33e466b17e81f4103d54db6a6f040c3fbfdf1400'
  is: 5
  says: owner 0x33e466b17e81f4103d54db6a6f040c3fbfdf1400 has nonce 5
  for:
  - notes
- id: c3
  code: '0x969cb2ac17a6a0c16157df84ec727a8585e6da73'
  is: empty
  says: owner 0x969cb2ac17a6a0c16157df84ec727a8585e6da73 has no code
  for:
  - evidence-1
  - justification
- id: n3
  nonce: '0x969cb2ac17a6a0c16157df84ec727a8585e6da73'
  is: 0
  says: owner 0x969cb2ac17a6a0c16157df84ec727a8585e6da73 has nonce 0
  for:
  - notes
- id: c4
  code: '0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a'
  is: empty
  says: owner 0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a has no code
  for:
  - evidence-1
  - justification
- id: n4
  nonce: '0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a'
  is: 0
  says: owner 0x0c056e65795bf5851c3bf87dfeaa597f3c88af1a has nonce 0
  for:
  - notes
- id: c5
  code: '0x09a048bb740f946c0da213bb976f803b35438409'
  is: empty
  says: owner 0x09a048bb740f946c0da213bb976f803b35438409 has no code
  for:
  - evidence-1
  - justification
- id: n5
  nonce: '0x09a048bb740f946c0da213bb976f803b35438409'
  is: 0
  says: owner 0x09a048bb740f946c0da213bb976f803b35438409 has nonce 0
  for:
  - notes
- id: tezos
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 144
  - 150
  has: /// @param tezosOperation Identifier of the tezos operation used to burn corresponding wrapped assets
  says: a release names the Tezos operation that burned the wrapped assets
  for:
  - what
  - whose
- id: once
  source: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  file: contracts/WrapMultisig.sol
  lines:
  - 158
  - 166
  has: tezosOperations[tezosOperation] = true;
  says: the operation id is marked used in the same call that checks the signatures, so a call that fails leaves
    it unused
  for:
  - action
  - what
- id: rel1
  logs: '0x514910771af9ca656af840dff83e8264ecf986ca'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005dc76fd132354be5567ad617fd1fe8fb79421d82'
  - '0x0000000000000000000000003c511a3997683cc2b647a7769a54b678928dbfb2'
  from: 23200250
  to: 23200250
  count: 1
  says: the release in block 23,200,250 paid LINK from the multisig to 0x3c511a3997683cc2b647a7769a54b678928dbfb2
  for:
  - evidence-3
  - what
- id: rel2
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005dc76fd132354be5567ad617fd1fe8fb79421d82'
  - '0x0000000000000000000000000d46aa495f426aed1121fdb30d67c78f3029ff3e'
  from: 23180069
  to: 23180069
  count: 1
  says: the release in block 23,180,069 paid DAI from the multisig to 0x0d46aa495f426aed1121fdb30d67c78f3029ff3e
  for:
  - notes
- id: tx2
  tx: '0x6605c15b8277c869c58d5f3fdfa874df6bdba4bdb7911d0fafac9bbbea6cb3df'
  to: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  ok: true
  says: an execTransaction in block 23,180,069 succeeded
  for:
  - notes
- id: u1
  code: '0x3c511a3997683cc2b647a7769a54b678928dbfb2'
  is: empty
  says: the recipient 0x3c511a3997683cc2b647a7769a54b678928dbfb2 has no code
  for:
  - evidence-3
- id: u1n
  nonce: '0x3c511a3997683cc2b647a7769a54b678928dbfb2'
  is: 21
  says: the recipient 0x3c511a3997683cc2b647a7769a54b678928dbfb2 has nonce 21
  for:
  - notes
- id: twelve0
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23179000
  to: 23180999
  count: 3
  says: the multisig emitted ExecutionSuccess 3 times in blocks 23,179,000 to 23,180,999
  for:
  - evidence-3
- id: twelve1
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23181000
  to: 23182999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,181,000 to 23,182,999
  for:
  - evidence-3
- id: twelve2
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23183000
  to: 23184999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,183,000 to 23,184,999
  for:
  - evidence-3
- id: twelve3
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23185000
  to: 23186999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,185,000 to 23,186,999
  for:
  - evidence-3
- id: twelve4
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23187000
  to: 23188999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,187,000 to 23,188,999
  for:
  - evidence-3
- id: twelve5
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23189000
  to: 23190999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,189,000 to 23,190,999
  for:
  - evidence-3
- id: twelve6
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23191000
  to: 23192999
  count: 1
  says: the multisig emitted ExecutionSuccess 1 times in blocks 23,191,000 to 23,192,999
  for:
  - evidence-3
- id: twelve7
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23193000
  to: 23194999
  count: 7
  says: the multisig emitted ExecutionSuccess 7 times in blocks 23,193,000 to 23,194,999
  for:
  - evidence-3
- id: twelve8
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23195000
  to: 23196999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,195,000 to 23,196,999
  for:
  - evidence-3
- id: twelve9
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23197000
  to: 23198999
  count: 0
  says: the multisig emitted ExecutionSuccess 0 times in blocks 23,197,000 to 23,198,999
  for:
  - evidence-3
- id: twelve10
  logs: '0x5dc76fd132354be5567ad617fd1fe8fb79421d82'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23199000
  to: 23200999
  count: 1
  says: the multisig emitted ExecutionSuccess 1 times in blocks 23,199,000 to 23,200,999
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5dc76fd1-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrapMultisig (Tezos wrap; 2.72 WBTC locked by users; dormant: last release block 23,200,250,
    no calls in 90 days). execTransaction (no caller check: the payee or anyone submits) releases only on ECDSA
    signatures of 3 of the 5 stored owners naming a Tezos burn; OZ recover reverts on empty, no ERC-1271; a failed
    release leaves the Tezos operation unused. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness.
    Action: the administrator, a 4-of-6 Safe 1.1.1 0x5b64...7698, swaps an owner out with swapOwner before its account
    takes code; unsubmitted releases it co-signed need re-signing by three other owners. History: first accepted
    as a PQ-17 notice; reopened when the Wormhole author noted users submit owner-signed releases; redone to LOW
    PQ-15; its refuter showed the user burns before owners sign, so nobody acts on the signature, and the reader
    ruled (new ruling in local://rulings.md) that such bridge releases are PQ-17 notices when signers or a live
    admin can re-sign or void them; redone again to the notice; the same refuter agreed with no objection.'
related: []
---

## What happens

Wrap's multisig pays out tokens users unwrap from Tezos on a release signed with ECDSA by 3 of its 5 owners, which the payee or anyone submits. An owner whose account takes real code stops counting, and releases it co-signed fail until other owners re-sign; EIP-7702 delegations keep working.

## Evidence

- [execTransaction](https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code) needs ECDSA signatures from 3 of the 5 owners, none with code; an owner calling it without them fails.
- [swapOwner](https://etherscan.io/address/0x5dc76fd132354be5567ad617fd1fe8fb79421d82#code) lets only the administrator, a 4-of-6 Safe with nonce 39, replace an owner; its call succeeds at the block.
- [A release](https://etherscan.io/tx/0xecff20142c2b98bb8858d75484e8537c1386ec4963c3e830532f390be4d01e82) in block 23,200,250 was sent by the account it paid; the multisig holds 2.72 WBTC users locked.

## Reviewer notes

### Mechanism

A user burns wrapped assets on Tezos; the owners sign a release naming that Tezos operation (WrapMultisig.sol 144-150), and the payee or anyone submits it: execTransaction has no caller check. The twelve releases in blocks 23,179,000 to 23,200,999 were each sent by the account they paid, with three signatures: 0x3c511a3997683cc2b647a7769a54b678928dbfb2 and 0x0d46aa495f426aed1121fdb30d67c78f3029ff3e, neither an owner. execTransaction (151-170) marks the operation id used, hashes the call with the domain separator and calls _checkSignatures (226-253): for each of threshold signatures it recovers the signer with ECDSA.recover and requires a stored owner in ascending order, else the whole call reverts and the id stays unused. There is no ERC-1271 or code-size branch. A release that one of its three signers voids by taking real code can be signed again by three other owners. Five owners, threshold 3. The owner set is changed only by the administrator (WrapManager.sol 18-24): addOwnerWithThreshold, removeOwner, swapOwner (112-138), changeThreshold. The administrator is a version 1.1.1 Safe with six owners and threshold 4, nonce() 39; swapOwner from it succeeds at the block. The multisig is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding (the previous draft, LOW): the user burns on Tezos before the owners sign a release naming that burn, and other owners can sign it again or the administrator Safe can swap owners without migrating; a migrated co-signer leaves the user where a refusing owner would, so this is a rotate notice.
- Ruled out: an ERC-1271 path for owners with code: _checkSignatures (WrapMultisig.sol 226-253) only recovers with ECDSA.
- Ruled out: a lost release: a failed execTransaction reverts, so the Tezos operation id stays unused (lines 158-166) and three other owner signatures still release it.
- Ruled out: a direct path: an owner calling execTransaction without signatures reverts with WRAP: SIGNATURES_DATA_TOO_SHORT, and an owner calling swapOwner reverts with WRAP: METHOD_CAN_ONLY_BE_CALLED_BY_ADMINISTRATOR.
- Ruled out: owners already affected: all five have no code at the block; four, including 0xd601092432ab4611995e9163c7b2995bc15e28a3, have nonce 0 and 0x33e466b17e81f4103d54db6a6f040c3fbfdf1400 has nonce 5.
- Ruled out: a dead administrator: it is a 4-of-6 Safe with nonce() 39 whose six owners have no code, and swapOwner called from it succeeds at the block.
- Ruled out: an unused address: the dossier lists no calls in the last 90 days, but the multisig holds 2.72 WBTC users locked; no other address runs this code.
- Ruled out: a break with nobody migrating: ECDSA.recover gives the precompile all remaining gas; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
