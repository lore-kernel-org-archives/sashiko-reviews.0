Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621792;
	b=RTNfK7U9S8WSKSdO8rmp54vWN3pWy5zH+tUpBD7WZ+JRL5mw99X2J3pg776tBNf9GIHh
	 4v4JeW3hZ6WPqGHKjxvZ2P5HUnv1kb7SZzBrToiJ5l6bw6odm+FRT3n8F7oNtFumiPQbD
	 qZ7ujpjJkxFUBe4taZUqROfsIuvHC3F6ltypv+6h/loX8/GJc6ThRJ6CBWq5t2jrAmveB
	 a/KHc7PD4apnUelLxThZZXOiz3S2kA3tH8LIGCfwsIgrTMKgBJ+lsDWxZo6I3cdPqvkXQ
	 3CpPD3XOIMDN2+NXthVlfH92JrLDgWMySZiSHA+XYfT8sLE9WblHa63suKD2Cs4HI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621792;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Bt9cMs+av6X1zUnhRGBFDKX/5Sg2FqB8ai9OWb+yN6s=;
	b=XcNbAfQhQUJ3hxdgCwLmn4j2K2ZXBZEScJM4ARXSyOaKpgJGZcACfQJTVH48dp/a9kZD
	 Gq1AHEvBgzL836Fzl1OglP+wU1vAm/7i8uNcPtvwrZgmbsF5agH6DvMGwJms4SJ68xrh8
	 JqjhdfL0T6W+9/VQcdazr7K/ieXSwaOpP4EdtoBse1y26gnFNmNxH9Rq250OHnqr1hfeh
	 3PdhTUQBx55UN01MDPvKQWLryK0HwpVTiNXHDqj3Pp+wBhOvoY3lZrYP2S5x2n6fUpMq4
	 7DQhDkJik9ZkzUzUdpeYVYN/O1kUYZ/dLSorXnp5xvQJiCBr0RXlaivVB59cNbbJH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DnIXVDs+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06AA606EFE3
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 19:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06AA606EFE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DnIXVDs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797621790;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bt9cMs+av6X1zUnhRGBFDKX/5Sg2FqB8ai9OWb+yN6s=;
	b=DnIXVDs+c1KfCVfqj02bDFwkhp8ElxKZV0D7oSYMPU1X5LUWHdo2nuCJkwz3hZuh/4rV7E
	w1np07LEGrjafNhNk9vj1I+7OLziEvkl2tuZSfocvwopEmygMjV2whTZyqkwiyq/UdWChX
	TKC38h1kcY4DhzSlZCVougjx0iSMeew=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-564-1NPbJ8MYMEeisaWxxCllLA-1; Fri,
 18 Dec 2026 19:23:06 +0000
X-MC-Unique: 1NPbJ8MYMEeisaWxxCllLA-1
X-Mimecast-MFC-AGG-ID: 1NPbJ8MYMEeisaWxxCllLA_1797621785
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 902F11965629;
	Fri, 18 Dec 2026 19:23:05 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5D8251956086;
	Fri, 18 Dec 2026 19:23:04 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH v3 5/6] KVM: x86: register asynchronous page fault waits with interrupts disabled
Date: Fri, 18 Dec 2026 20:23:02 +0100
Message-ID: <20261218192302.379167-1-pbonzini@redhat.com>
In-Reply-To: <sashiko-outbox-278453@kernel.org>
References: <20261218183818.345789-1-pbonzini@redhat.com> <20261218183818.345789-6-pbonzini@redhat.com> <sashiko-outbox-278453@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: HHkl4GX8ULy3F7HcV8sENU7oKCXvmLn1mJMYpLbXeD8_1797621785
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Fri, 18 Dec 2026 18:52:37 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: SVM: deferred apf_reason.flags reset panics on
>   trace_kvm_exit() faults
> - [Low] KVM: x86: unconditional stack zero-init of host_apf_node in
>   vcpu_enter_guest()
> --
>
> commit 1c8dabef697a6e74b4aeb9d47e8b698fbec3116c
> Author: Paolo Bonzini <pbonzini@redhat.com>
>
> KVM: x86: register asynchronous page fault waits with interrupts disabled
>
> This commit moves host asynchronous page fault detection and waiter queuing
> into the IRQ-disabled exit path (handle_exit_irqoff) via a new
> EXIT_FASTPATH_APF fastpath, and removes vcpu->arch.apf.host_apf_flags.
>
> Link: https://patch.msgid.link/auqAsEk9o6buPNiR@google.com
>
> [ ... ]
>
>> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
>> index cfb529a76d1f0..f4d3e5f2a4884 100644
>> --- a/arch/x86/kvm/svm/svm.c
>> +++ b/arch/x86/kvm/svm/svm.c
>
> [ ... ]
>
>> @@ -4752,11 +4751,6 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
>>  	 */
>>  	sync_cr8_to_lapic(vcpu);
>>  
>> -	/* if exit due to PF check for async PF */
>> -	if (svm->vmcb->control.exit_code == SVM_EXIT_EXCP_BASE + PF_VECTOR)
>> -		vcpu->arch.apf.host_apf_flags =
>> -			kvm_read_and_reset_apf_flags();
>> -
>>  	kvm_clear_available_registers(vcpu, SVM_REGS_LAZY_LOAD_SET);
>>  
>>  	trace_kvm_exit(vcpu, KVM_ISA_SVM);
>
> [Severity: High]
> Can deferring kvm_read_and_reset_apf_flags() past trace_kvm_exit() panic an
> L1 SVM host?

For better or worse, this has always been true for VMX, which does the
reset in handle_exception_irqoff(), called from vt_handle_exit_irqoff().

Paolo

