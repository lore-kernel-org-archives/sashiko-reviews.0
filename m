Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853678;
	b=cSyi87eQVraJaOBdAj74KCuTxiXDLvSkpMx5XMGP57iVMcGIaJhdPmEh0yru8E6dvdvC
	 AatmYn5fsqymtvCVDAk773cTGVczSWeAsHFMJ+SZtOuEjH2GNi64/0VzFWMDmm+dSJwNK
	 eEo6XqXCLdvnIk/d/4FQkrD5F34zKpDyQEHbXAWi8apSNsZ9Yuq1mU1xj4OpDdOx4s1VR
	 fACs1UctzgJP+YljPNbg/KWiwgSEh099ubogI70SG17xyybpkWeSsduBTxMa2HH003MZ8
	 68THCQyoSDOiro9cArCG2XEhO4K4XC21IKIFLbPY0ENj90JvTRpBuqloc+5P0KKCgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853678;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=FHbnG46LCeU6Wzrs0rDbHCqzmzAkNFFVh4Xw0r1LEuA=;
	b=p2gOg5bje3HBq+cBnSidTMpj6UNVWNudLT0yBJTqHNVAEtucs0EH/yOFlVIZmIQC164I
	 blXHsw0WDPU+7WyfdHhq+ApWOWNmCcgnZb2icreHx0uABNFwb40fsyjZyztdIO3cmgHPJ
	 cEFRGHUJuObB2MG/peZ86t3ecWI5e8Cz9vV6F3umvP46VongPwdqmUcxCbuF+LWh9BTfH
	 lkRE+Cai4HFeMGiJPR+KDBN58RGlGgPVlB45wTnNGOQft+4zyJTMzuAmPkfuPJPIuEUo2
	 x9M7xOr6Kyx0SfVavoGW7ApXlCcw8cbD0GhIdK7ulVbRlci2081zKHRtKlo5c33aNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KNZgpxc4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D7606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KNZgpxc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FHbnG46LCeU6Wzrs0rDbHCqzmzAkNFFVh4Xw0r1LEuA=;
	b=KNZgpxc4jtl5SNaes4PZqW9D10dcRngexikEylEXSKq8E+40jg71todDvEmOlz94wQ+mZf
	W2M5Pag6Li03E1jjfTVfMIjcPTgZv8sRQXq6df7YqlpVv92ljoURynjYCnnC8KmXnF4crm
	3aFI/E3Dymbx5z/27SyO1eNaMe4lW/M=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-570-iDgx0oj0OsCU4FI5tTNFlA-1; Wed,
 9 Dec 2026 22:01:11 +0000
X-MC-Unique: iDgx0oj0OsCU4FI5tTNFlA-1
X-Mimecast-MFC-AGG-ID: iDgx0oj0OsCU4FI5tTNFlA_1796853670
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DA08518C47F0;
	Wed,  9 Dec 2026 22:01:09 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E88A1803AC9;
	Wed,  9 Dec 2026 22:01:07 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user floating-point registers
Date: Wed,  9 Dec 2026 14:01:06 -0800
Message-ID: <20261209220106.2510309-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-259392@kernel.org>
References: <sashiko-outbox-259392@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: gXl3hHxIrtwME_O8K3HBsiYrgJCKnjHc32ReYNFMJMw_1796853670
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

> Can regset_get(current, ...) return stale FP registers on MIPS and
> C-SKY?

Yes, this looks right. On both, the NT_PRFPREG getter reads the saved
thread state without first saving the live FPU state when the target is
current, so the kfunc can return stale values. As far as I can tell,
core dumps have the same problem there, since they call the same getter
on current. The other architectures with uprobes save current's live
state in their getters.

I think the fix belongs in those two getters rather than in the kfunc.

> Does hardcoding NT_PRFPREG prevent uprobes from reading hardware FP
> registers on ARM, AArch32 compat, and x86-32?

This is intentional. The kfunc returns what PTRACE_GETREGSET returns for
NT_PRFPREG, so the contents are up to each architecture:

- On 32-bit ARM it's the FPA state; the VFP registers are in NT_ARM_VFP.
- AArch32 tasks on arm64 have no NT_PRFPREG, so the kfunc returns
  -EOPNOTSUPP.
- On x86-32 the ABI passes floats on the stack and returns them in
  st(0), which NT_PRFPREG includes.

I didn't take the note type as an argument because other regsets can be
much larger than the on-stack buffer (x86 XSTATE, arm64 SVE), and their
getters would each need checking for use from this context. Reading
NT_ARM_VFP on 32-bit ARM could be a follow-up if there's interest.

> Is sizeof(elf_fpregset_t) large enough for 32-bit compat tasks on SPARC64?

No, but it's safe: the range is checked against sizeof(elf_fpregset_t)
as well as the regset size, so reading past the native size in a compat
task returns -EINVAL rather than overflowing. I don't think 32-bit tasks
on sparc64 justify a larger buffer, but I can change it if anyone
disagrees.

Derek

