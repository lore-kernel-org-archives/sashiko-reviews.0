Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877758;
	b=u0hvhRZZtszUpmNex2/fBXu/eGzgxgT3xgqlqRhTGxlCbex6yk0+7EBe3r6IQkLd7cNg
	 ncqWr8bUurfVDHfZx+ux2LoTsd4LViXzkGr7/z9pOiExugiQmVnHtlUPC9hV8v1Oe3qao
	 dE5OWEW3feeQgUqftzik5Jay0FpnOnl0EwFBRDkHxgvXcQ0LSIM5SJGjAdIEWLBCt9hcU
	 7WWRQ3+U1BdwLUX3aIec0H8FIUcByHsMcLbO8TEOovDLm2fWK9gKHc2dEvC2EFM6Hyc08
	 GNgXfiWXVuUX7partfoAxXM2ev0XCCq7D+NkPyIg9j+aY7Ve1n8f/9HnmZBfLYhGsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877758;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Us1N9AlPJ4DWuQTJma58tpKodR9bmre5Wxz+airECYE=;
	b=GhLHk+peo8YIx24czrSBKy0AdO6740sRs2ExR0Ofw6kbtVgkSTvOwQ2eoxFSZ52CI2Mu
	 pPY+WpSNOj3W7/BOsx5bKiYNignd2e2gnvIf5eze8qKPMKCKicb6ce4EdxYoZCCpd7qRX
	 rdrb+90uz80RbunrtbAvlIO1zNx1Z1ABkXSmrlNsayEb3ksGCJIP6D1lvKRiFEqLur24W
	 FCrsS9LiPdioGKnGITG1KEV8MDlV3k8cwGWPT39YqnLXlrT4+zvJxADXB+Vnc0j2ZGQGd
	 EWL9q8vAGWFMiVF6WOoG6t4IEpliWWTkRyYDEus6UMujIY9TVPnQuQCCSMcHTJbKd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a9iIVPgd;
	arc=none smtp.remote-ip=95.215.58.181
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D200D606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D200D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a9iIVPgd
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=eejueQGgMmyRoq255Sdr2syeBSmeh3amyvN9DGNLnAU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877755; v=1; x=1797482555;
 b=a9iIVPgdzY0zVCKRISk21rrVxDfJZdHkjfQz4J0R/JphM5zAO1pdbSlbSablQOoy4YiCi+BL
 gIbftQSr/MbFi7OftEsMRaytUsCqNhY/1Uvp2xJggR7anf4a+2gI8Fm+wHVQ2uiVhMSUkWNBDBy
 13mZNWgX0lJz0F2I8+Vnymrg=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 638ec061b49a9f5c;
	Thu, 10 Dec 2026 04:42:35 +0000
X-Mizu-Trace-ID: 638ec061b49a9f5c
X-Migadu-Flow: FLOW_OUT
Message-ID: <56e4254b-6ca8-4169-b3b2-ed75a1e214fd@linux.dev>
Date: Wed, 9 Dec 2026 20:42:32 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v4 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261210030132.45016-1-yonghong.song@linux.dev>
 <20261210030151.45107-1-yonghong.song@linux.dev>
 <sashiko-outbox-260057@kernel.org>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <sashiko-outbox-260057@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/9/26 7:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: insn_imm_fits() mishandles signed 32-bit SDIV/SMOD
>    immediate range
> --
>
> commit 8487a327c7dca82f8fbd4c7233fb3e9c06eeb0b2
> Author: Yonghong Song <yonghong.song@linux.dev>
>
> libbpf: Poison an ALU relocation whose value does not fit in the imm
>
> This commit adds insn_imm_fits() to check whether a CO-RE relocation value
> fits in the 32-bit immediate of an ALU or ALU64 instruction, poisoning the
> instruction and warning if it does not.
>
>> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
>> index b54227faf670f..5ac4cbcfa2ff5 100644
>> --- a/tools/lib/bpf/relo_core.c
>> +++ b/tools/lib/bpf/relo_core.c
>> @@ -1031,6 +1031,14 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>>   	}
>>   }
>>   
>> +/* ALU zero-extends imm, ALU64 sign-extends it */
>> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
>> +{
>> +	if (BPF_CLASS(insn->code) == BPF_ALU)
>> +		return val == (__u32)val;
>> +	return (__s64)val == (__s32)val;
>> +}
>> +
> [Severity: Medium]
> Does insn_imm_fits() handle 32-bit signed division and modulo (BPF_ALU
> with BPF_DIV or BPF_MOD and insn->off == 1)?

The ALU/ALU64 insns here are for CO-RE relocations.
BPF_ALU/ALU64 with BPF_DIV/BPF_MOD are not related to CO-RE relocations,
so we are fine here.

>
> Unlike other BPF_ALU instructions, 32-bit signed division and modulo
> interpret imm as a signed 32-bit integer in ___bpf_prog_run() and the
> JITs.  Because kernel/bpf/relo_core.c includes this file, BPF_PROG_LOAD
> core_relos can reach bpf_core_patch_insn() on arbitrary BPF_ALU insns.
>
> With the unsigned check, a value in [0x80000000, 0xffffffff] bypasses
> poisoning and executes as a negative divisor or modulus, while a valid
> negative value in [-2^31, -1] is poisoned and regresses programs that
> previously loaded.
>
> Checking (__s64)val == (__s32)val when BPF_OP(insn->code) is BPF_DIV or
> BPF_MOD with insn->off == 1 would handle both cases.
>

