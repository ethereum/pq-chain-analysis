---
id: contract-8637d273-rotate-signer-before-migrating
format: 2
title: ChainPort signatory key fails here once its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signatory's account moves to real code; the congress contract can set a new signatory.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  project: chainport
  code: bytecode
  code_url: https://etherscan.io/address/0x8637d273285faa6794e3d4d1ca180ad52575dce6#code
  proxy_of: '0x395c2eaa45865870d735074093720819359b6d0a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x63d572d781ed8d18d823462aa2a4d51d7ac4f29f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signatory with setSignatoryAddress, by a congress vote, before moving the current signatory's
  account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000395c2eaa45865870d735074093720819359b6d0a'
  says: the proxy's EIP-1967 implementation slot holds 0x395c2eaa..., the code the checks below read
  for:
  - evidence-1
  - what
- id: signatory
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  fn: signatoryAddress()(address)
  args: []
  is: '0x75187213ef5b4dde3febdf779b12504e078069b0'
  says: the signatory stored in the proxy is 0x75187213...
  for:
  - what
- id: sigcode
  code: '0x75187213ef5b4dde3febdf779b12504e078069b0'
  is: empty
  says: the signatory's account has no code at the block
  for:
  - what
- id: congress
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  fn: chainportCongress()(address)
  args: []
  is: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  says: the address the proxy stores as chainportCongress is 0xb6b4c7ac...
  for:
  - action
  - evidence-3
  - justification
  - project
  - what
- id: congresscode
  code: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  is: contract
  says: the congress address is a contract
  for:
  - action
- id: congressname
  source: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  file: ChainportCongress.sol
  line: 36
  has: string public constant name = "ChainportCongress";
  says: the verified source of the congress contract names it ChainportCongress
  for:
  - project
  - what
- id: quorumline
  source: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  file: ChainportCongress.sol
  lines:
  - 181
  - 195
  has: require(proposal.forVotes >= membersRegistry.getMinimalQuorum());
  says: the congress executes a proposal for a member once its votes in favour reach the registry's quorum
  for:
  - action
  - evidence-3
- id: execcall
  source: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  file: ChainportCongress.sol
  lines:
  - 197
  - 207
  has: proposal.targets[i].call{value:proposal.values[i]}(callData);
  says: an executed proposal makes the congress call the target with the proposal's calldata
  for:
  - action
  - evidence-3
- id: onevote
  source: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  file: ChainportCongress.sol
  lines:
  - 234
  - 240
  has: 'require(receipt.hasVoted == false, "ChainportCongress::_castVote: voter already voted");'
  says: each voter counts once on a proposal
  for:
  - evidence-3
- id: registry
  call: '0xb6b4c7ac240b1f176c5589d064733066a83884a1'
  fn: getMembersRegistry()(address)
  args: []
  is: '0x1dee7be5415f6fdcc8515ca06ae8d9afb550abca'
  says: the congress reads its members and quorum from the registry 0x1dee7be5...
  for:
  - evidence-3
- id: members
  call: '0x1dee7be5415f6fdcc8515ca06ae8d9afb550abca'
  fn: getNumberOfMembers()(uint256)
  args: []
  is: '4'
  says: the registry lists four congress members
  for:
  - action
  - evidence-3
  - justification
- id: quorum
  call: '0x1dee7be5415f6fdcc8515ca06ae8d9afb550abca'
  fn: getMinimalQuorum()(uint256)
  args: []
  is: '3'
  says: the registry's quorum is three votes
  for:
  - action
  - evidence-3
  - justification
- id: bridgea
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  data: '0x38d9e223'
  is: '0x000000000000000000000000763a0ca93af05ade98a52dc1e5b936b89bf8b89a'
  says: the first caller address stored in the proxy (storage slot 3) is 0x763a0ca9...
  for:
  - what
- id: bridgeb
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  data: '0x7b3b49ec'
  is: '0x000000000000000000000000d02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  says: the second caller address stored in the proxy (storage slot 4) is 0xd02c8a35...
  for:
  - evidence-2
  - what
- id: stranger
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  fn: verifySignature(bytes32,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: Action restricted only to Chainport Bridge
  says: a caller that is neither stored bridge is refused with the code's Chainport Bridge error
  for:
  - evidence-2
- id: bridgecall
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  fn: verifySignature(bytes32,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845434453413a20696e76616c6964207369676e61747572650000000000000000'
  says: from the stored bridge the call reaches the recovery, and a recovery that returns nothing reverts (ECDSA
    invalid signature)
  for:
  - evidence-2
  - what
- id: gate
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b6000600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614806110535750600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16145b6110a857
  says: verifySignature first tests that the caller equals the address in slot 3 or the one in slot 4
  for:
  - what
- id: gatemsg
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b6110a8576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401808060200182810382526032815260200180611ce260329139
  says: when the caller is neither, it reverts with the 50-byte error text stored at the end of the code
  for:
  - what
- id: compare
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16611140
  says: verifySignature then loads the signatory from slot 2 to compare it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: compareend
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b61198f90919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff16149050939250505056
  says: it calls the recovery routine and returns whether the recovered address equals the loaded signatory
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa158015611b93573d6000803e3d6000fd5b
  says: the routine clears one word, then calls precompile 1 with all gas (GAS, STATICCALL) and that word as output
  for:
  - evidence-1
  - what
- id: zero
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415611c4257
  says: it reads the output word and jumps to the revert when the recovered address is zero
  for:
  - evidence-2
  - justification
  - what
- id: cmpmint
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 61124b565b9050600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16149150509897505050505050505056
  says: verifyMint recovers through routine 0x124b and returns whether the result equals the signatory in slot 2
  for:
  - evidence-1
  - what
- id: cmpwithdraw
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 61135f565b9050600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16149150509897505050505050505056
  says: verifyWithdraw recovers through routine 0x135f and returns whether the result equals the signatory in slot
    2
  for:
  - evidence-1
  - what
- id: cmphash
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 610cc684846000611473565b9050600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16149150509291505056
  says: recoverSigFromHash recovers through routine 0x1473 and returns whether the result equals the signatory in
    slot 2
  for:
  - evidence-1
  - what
- id: recover2
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600060018883868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa158015611770573d6000803e3d6000fd5b
  says: routine 0x1473 clears one word, then calls precompile 1 with all gas and that word as output
  for:
  - evidence-1
  - what
- id: zero2
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561181f57
  says: routine 0x1473 jumps to its revert when the recovered address is zero
  for:
  - what
- id: setsel
  selector: '0x395c2eaa45865870d735074093720819359b6d0a'
  fn: setSignatoryAddress(address)
  says: the code has the selector of setSignatoryAddress(address)
  for:
  - action
  - evidence-3
- id: setter
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b610739611186565b600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561077357600080fd5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setSignatoryAddress runs the congress test, refuses the zero address and writes its argument to slot 2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: congressgate
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600060029054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461124957
  says: the congress test requires the caller to equal the address at slot 0, byte offset 2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: getter
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600060029054906101000a900473ffffffffffffffffffffffffffffffffffffffff168156
  says: chainportCongress() returns that same address, from slot 0 at byte offset 2
  for:
  - action
  - evidence-3
- id: sigget
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff168156
  says: signatoryAddress() returns the address in slot 2, the one the four functions compare with
  for:
  - what
- id: no1271
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8637d273, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainPort signature validator proxy (unverified code, read from bytecode): for its two stored
    bridges it recovers the signer with ECDSA, all gas forwarded, and compares it with one stored signatory, a key
    with no code at the block; no contract-signature path. The verified ChainportCongress contract (four members,
    quorum three) can set a new signatory. Both bridges name this validator and are not frozen, so the path is live.
    PQ-17 INFORMATIONAL, a candidate on bytecode evidence, with one open question: whether the bridges release only
    on this validator''s answer. Fix: the congress sets a new signatory before the key''s account takes real code.
    No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: the four recovering functions compare the result with the stored signatory, both STATICCALLs go to precompile 1; the congress sets a new one; stated live; candidate with one question"
  claims: "435520d350a3f674a204ce75ca35118ca12843f495c3484bff3ed412d5b70e7f"
related: [contract-d02c8a35-sender-gas-limits]
---

## What happens

This validator checks signatures for two ChainPort bridges: it recovers the signer with ECDSA and compares it with one stored signatory. If the signatory's account moves to real code, its signatures fail here; the congress contract can set a new signatory. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x395c2eaa45865870d735074093720819359b6d0a#code) behind the proxy recovers the signer with ECDSA, compares it with the stored signatory and asks no contract.
- Called by the stored [bridge](https://etherscan.io/address/0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c), it reverts when the recovery returns nothing; another caller is refused.
- Only the [congress](https://etherscan.io/address/0xb6b4c7ac240b1f176c5589d064733066a83884a1#code) may call setSignatoryAddress; it acts on three votes of its four members.

## Reviewer notes

### Mechanism

Unverified code behind a transparent proxy, read from the disassembly; names are hashed guesses that match the selectors (0x38d9e223 and 0x7b3b49ec stay unnamed). verifyMint, verifyWithdraw, recoverSigFromHash and verifySignature each require the caller to be the address in slot 3 or slot 4, then recover: the first three through routine 0x1473, the last through an ECDSA routine at 0x198f. Both routines clear the output word, call precompile 1 with all gas and revert when the result is zero; each function returns whether the result equals the signatory in slot 2. An empty recovery therefore reverts. setSignatoryAddress writes slot 2 for the address at slot 0, offset 2: the verified ChainportCongress contract, which executes a member's proposal once three of its four members voted for it. The validator has no pause, window or cap of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a contract-signature path: no CALL or DELEGATECALL in the disassembly, both STATICCALLs go to precompile 1, 1626ba7e and 0b135d3f are absent; the one EXTCODESIZE tests the contract's own address in the initializer.
- Ruled out: code not in use here: the proxy has its own signatory, congress and two caller addresses at the block.
- Ruled out: key unset or a contract: the signatory is not zero and has no code at the block.
- Ruled out: setter closed: the congress has four members and a quorum of three; whether the member keys are in use was not read. The proxy admin could also change the code; its owner was not read.
- Ruled out: path closed for good: the validator's one guard is the caller test, and both callers are set. The bridges' own guards were not read (other rows).
- Ruled out: an answer without the signature: all four functions end in the comparison with slot 2.
- Ruled out: a rated signature finding: the validator answers in the same call that asks; nothing read here shows a party that acted on an issued signature and cannot get a new one from a new signatory.
- Ruled out: a break with nobody migrating: both recoveries forward all gas. The study's record has a release through 0xd02c8a35... (0xa2fffe26...) that fails under the new price at its sender's gas limit: the matter of the sender-gas-limits rows, not of this notice.

### Questions

- Do the bridges 0x763a0ca9... and 0xd02c8a35... release or mint only when this validator answers true? Their code is not verified and was not read, nor what they hold, so whose funds depend on the signatory is left empty. A replay of a release with real code at the signatory (run eip8151_signer_code of 0xa2fffe261769bd6997bc6487f8335f3a424834b90c4de8c719e4c725c866618a) would show it; this row's dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
