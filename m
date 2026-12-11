Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014366;
	b=ZGxhvoJnYrt+G5fHhAvRG42sxo5CTVak5pD6M5ioY1fhI6LgaW0nAYBNfJrYnTXPzLqn
	 g5OcqrIhO8qGVRTdlstHmFj4tFT9YK4LW7Gp8ZGJH6/+fwwViIiILN+4ATFNMg+OpCLC/
	 ipbMsrGq+U5RqEbHAkEk0pRsgJz/CHKd315fGeP91FTMc9UGoYRkAIUT0v1m+vAK9SNHG
	 yfLdQPxGF2az6sdU4nTX21cUikxUcpT0v+AW1XQ9jJiqDlqYIU7tvY7IWZrlB2horeFEc
	 yt7mdxawpXs4DDu2R7Zd5HF9PtN6I/qgVOrNvW9IpojgidaWLgeGKuUNF/aonT6+APQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014366;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=GX0x0RaDoC85vqWFn+D4aGV5tAlUG/g7UTKJ66HO68c=;
	b=2UpB8EqW7b2oZYYYh5eNXGr6OM6TnNCPbIn2v26CmUIziXx1frXoh9qoREZBwTEvYxHp
	 qPrmKT87Z3IdT8yjU1xq3YvYy+eiaoplnk8v9mbnbhDW7xs7vyXzhWL4MOZ10YQOmuluC
	 q7w+nrBhTPEY7V+Sc3W/JiGoWhrIGfcbiCfMyr7/LXQAcjo0aBvIVuQ4ZZ3S/1NC31TC/
	 /G/fDpQTUw12emMhcqsL9DqHXdSc/90/lN/OPIaZYg9AkC99A2bjnnNewyCiqNwAsRiTc
	 pm3T4iqHd9G+Nqr1UMjyioEnWR2CuuDEH2Z12ZA/k8nVuas+0PZOyLchXFLNi21L7UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIZqGxpH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFDC606A334
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 18:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFDC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIZqGxpH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797014365;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GX0x0RaDoC85vqWFn+D4aGV5tAlUG/g7UTKJ66HO68c=;
	b=IIZqGxpHqaGPUBtystlqTrc57V4kalMs6RgucEsqzkGYDx6x4TDjUHApRHywSBhurM+8Sv
	9jAtqeJFPtOB/Qd32xnl8s/hxqcB7t9w43QutzE5j0Hu5LK1nJJVoY5E8nLO4NyDTzWGzK
	u1D6buiYbAIYgWbjK/UZ0U6JitP+Qbg=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-510-_KSCj0-4MIe-JMBnWTPwDQ-1; Fri,
 11 Dec 2026 18:39:20 +0000
X-MC-Unique: _KSCj0-4MIe-JMBnWTPwDQ-1
X-Mimecast-MFC-AGG-ID: _KSCj0-4MIe-JMBnWTPwDQ_1797014359
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5D57319560A0;
	Fri, 11 Dec 2026 18:39:19 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 373091956086;
	Fri, 11 Dec 2026 18:39:17 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: Maxim Levitsky <mlevitsk@redhat.com>,
	kvm@vger.kernel.org
Subject: Re: [PATCH v5 5/5] KVM: x86: nVMX: fix races in delivery of nested posted interrupts
Date: Fri, 11 Dec 2026 19:39:15 +0100
Message-ID: <20261211183916.1191554-1-pbonzini@redhat.com>
In-Reply-To: <sashiko-outbox-233779@kernel.org>
References: <20261125155819.408795-1-mlevitsk@redhat.com> <20261125155819.408795-6-mlevitsk@redhat.com> <sashiko-outbox-233779@kernel.org>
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
X-Mimecast-MFC-PROC-ID: fn2tjEdoUgC-rzQelJBxdOxg8p52ZaNxdtn7DdjRBas_1797014359
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 25 Nov 2026 16:50:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: nVMX: delayed KVM_NESTED_PI_ACTIVE misdelivers PI to
>   halted/restored L2
> --
>
> commit 1837fd79b0a3f7ab8c9981e92e02daa94e796f28
> Author: Maxim Levitsky <mlevitsk@redhat.com>
>
> KVM: x86: nVMX: fix races in delivery of nested posted interrupts
>
> This commit synchronizes nested posted interrupt delivery with nested VM
> exits using atomic operations on vcpu->arch.nested_guest_state and delays
> enabling nested posted interrupts until KVM_REQ_GET_NESTED_STATE_PAGES is
> processed when entering non-root mode outside of a VM-Entry.
>
>> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
>> index eb33528619c2f..d2f092fa076a6 100644
>> --- a/arch/x86/kvm/vmx/nested.c
>> +++ b/arch/x86/kvm/vmx/nested.c
> [ ... ]
>> @@ -3701,6 +3715,9 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
>>  			vmcs12->exit_qualification = failed_index;
>>  			goto vmentry_fail_vmexit_guest_mode;
>>  		}
>> +
>> +		if (nested_cpu_has_posted_intr(vmcs12))
>> +			nested_vmx_enable_posted_interrupts(vcpu);
>>  	} else {
>>  		/*
>>  		 * The MMU is not initialized to point at the right entities yet and
>> @@ -3712,9 +3729,6 @@ enum nvmx_vmentry_status nested_vmx_enter_non_root_mode(struct kvm_vcpu *vcpu,
>>  		kvm_make_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu);
>>  	}
>>  
>> -	if (nested_cpu_has_posted_intr(vmcs12))
>> -		atomic_or(KVM_NESTED_PI_ACTIVE | vmcs12->posted_intr_nv,
>> -			  &vcpu->arch.nested_guest_state);
>
> [Severity: High]
> Does deferring nested_vmx_enable_posted_interrupts() until
> KVM_REQ_GET_NESTED_STATE_PAGES cause nested posted interrupts to be
> misdelivered as L1 external-interrupt VM-Exits when an L2 vCPU is restored
> in a halted state?
>
> When nested_vmx_enter_non_root_mode() runs with from_vmentry == false
> (such as during KVM_SET_NESTED_STATE), KVM_NESTED_PI_ACTIVE remains clear
> until vcpu_enter_guest() processes KVM_REQ_GET_NESTED_STATE_PAGES.  If the
> restored L2 vCPU is in KVM_MP_STATE_HALTED, vcpu_run() enters vcpu_block()
> instead of vcpu_enter_guest().
>
> When a nested posted interrupt arrives to wake the halted L2 vCPU,
> vmx_deliver_nested_posted_interrupt() sees KVM_NESTED_PI_ACTIVE == 0,
> returns -1, and queues L2's posted_intr_nv into L1's LAPIC IRR.
> vcpu_block() then calls kvm_check_nested_events() ->
> vmx_check_nested_events() before KVM_REQ_GET_NESTED_STATE_PAGES is
> serviced:

I am not sure how likely this is to happen, but it is real; patch 4
makes vmx_check_nested_events() require both PI_ACTIVE and a matching
vector, but patch 5 then defers setting PI_ACTIVE on restore until
KVM_REQ_GET_NESTED_STATE_PAGES is serviced.

This should be enough in patch 5 to fix it:

if (nested_cpu_has_posted_intr(vmcs12) && irq == vmcs12->posted_intr_nv) {
	/*
	 * The PI page from vmcs12 is needed in order to sync its PIR to
	 * L2's IRR.  If it is not yet available, delay until KVM processes
	 * KVM_REQ_GET_NESTED_STATE_PAGES.
	 */
	if (block_non_injected_events ||
	    kvm_test_request(KVM_REQ_GET_NESTED_STATE_PAGES, vcpu)) {
		return -EBUSY;

	atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
	kvm_apic_clear_irr(vcpu, irq);
	goto no_vmexit;
}

Paolo



> arch/x86/kvm/vmx/nested.c:vmx_check_nested_events() {
>     ...
> 		if ((nested_state & KVM_NESTED_PI_ACTIVE) &&
> 			((nested_state & KVM_NESTED_PI_VECTOR_MASK) == irq)) {
> 			if (block_non_injected_events)
> 				return -EBUSY;
>
> 			atomic_or(KVM_NESTED_PI_PENDING, &vcpu->arch.nested_guest_state);
>
> 			kvm_apic_clear_irr(vcpu, irq);
> 			goto no_vmexit;
> 		}
>
> 		if (block_nested_events)
> 			return -EBUSY;
>
> 		nested_vmx_vmexit(vcpu, EXIT_REASON_EXTERNAL_INTERRUPT,
>     ...
> }
>
> Because KVM_NESTED_PI_ACTIVE is still clear, vmx_check_nested_events()
> does not recognize irq as L2's posted-interrupt notification vector and
> injects an EXIT_REASON_EXTERNAL_INTERRUPT VM-Exit into L1 instead of
> processing L2's posted interrupt descriptor.
>
> Similarly, if the restored L2 vCPU is runnable and receives a nested
> posted interrupt before vcpu_enter_guest() runs, the vector is placed in
> L1's LAPIC IRR without setting KVM_NESTED_PI_PENDING, so any higher
> priority nested VM-Exit (or a masked L1 PPR) causes __nested_vmx_vmexit()
> to miss __vmx_complete_nested_posted_interrupt().
>
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261125155819.408795-1-mlevitsk@redhat.com?part=5

