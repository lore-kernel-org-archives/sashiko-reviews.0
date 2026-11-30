Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065412;
	b=zOZYLeFqVdqFYRQcvfhGNnIdY/7dpLzMQK4FUjzgnIjdlkMOLJpQ8AX3wrid6QfIpjWS
	 OcyhBJfq2Vxiso7q6+4rAHH+Rt2qhrWxtZ4F8Q4FDyFVKmwnAF0Nf0PgVt4JI+KRpu02b
	 2afYypc3vBGqMkOE71GGjogkn0NEqyPN2Ni6J13VNS8POL4vUZwps72vScKMISegPtc8n
	 oUauDtuhOa0IzahliVcUD+Lke5pOwhmaC3HMpQi6Vet7ZQpAVwDr95J+Suq+5tiCbEHmE
	 7nGgW30q4VKCa5M094Jsnmm68LMOBX5gUSjl41B2mKYRYZpRM1BwY4yipEhh1a3IPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065412;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Status:
	 X-Rspamd-Server:X-Stat-Signature:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2hg2ptcKxP6eUOCFlKZ+QnzpjduKMq4SeN0XSOSgJP4=;
	b=tkYyoQGOZCaNU4u68lc5ymNGdjgK4qK/cnO2VK/xLvgsdOmzUDK5ZiUNZHNClLmX3bmE
	 yot3D9QOt/12TlGeR85s+oxQ9DKPzlYRNCMhY/C2+Oxfi1yfd3CB1QUwVRDEHckT9NqOQ
	 ELh/4lR43sUK/0oF09PACcslTYvlNbFwdp5k1XUUZqR7TobNQ3euZwh9vQtYV4Y4MMppq
	 Pba4OBUyRo8UQ7Lki9MKQ4dmj9Q2dTqOJIcN7/+dTJpuxBjtzAKzXLUBg8/PxsXh3hb6p
	 OB3LrkVCN5DBdffUZ1CplGUKwpmNRL0o0cB5zHZcM5fJ0cTusWyM6T2dOE8WY5GtmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=wPVbNsaW;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6379D606A320
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 19:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6379D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=wPVbNsaW
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0B524A89DD;
	Mon, 30 Nov 2026 19:03:28 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id 3A31233;
	Mon, 30 Nov 2026 19:03:27 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:03:25 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Dominik Maier" <dmnk@google.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/synthetic: bound dynamic string and stack
 stores to reserved size
Message-ID: <20261130140325.30a7b6e0@gandalf.local.home>
In-Reply-To: <sashiko-outbox-241572@kernel.org>
References: <20261130160412.2637358-1-dmnk@google.com>
	<sashiko-outbox-241572@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3A31233
X-Rspamd-Server: rspamout08
X-Stat-Signature: mcr1epe7q54s1qp3jrdwgphzm75r9qwe
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+mQbY8+GnoB987iVDxKUanAZI+5fOv2Vo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2hg2ptcKxP6eUOCFlKZ+QnzpjduKMq4SeN0XSOSgJP4=; b=wPVbNsaW6Yy+V97gMrDfG7v/v+NNBpZiqmrSD2YoObwRiB/eSpyNgtWGwaFE/cLeWn+IxQb1A1nTXCrqq4S/VpsTYK6NBLtgi39+/fhA9EcAkuVvwvJqdTnMRJEcc8Unwx9vufNKRu/xsLtfcXTEPNmTlxbXftRd1GdH+yHHfj8=
X-HE-Tag: 1796065407-824323
X-HE-Meta: U2FsdGVkX1+/4+vaCtQ72lpTzcx/VP1r38C6sURdVTCYXGLiI9oPwoDJGDjk2qM2qmF8QUWKItwLubSkvnswpO8dVWzlHY1BJLcBS9zRj+WNeH/zw5/70nsBjWQw3pH35uHm8w3QAUnf8Z4KhC4OTsNDgf+8kr3ocjiR2WpJvLQAx3dm6R3r6ZwfyPALhKAjCIVnbqaxB2dQmiHDRhOxt5WNAkRck8ckpLYuHTtKungNfOmJiHNHZtaPwJxyfIMi5jgnXATn4ZHPlwvCx1Q53tOpyTnRZwXYIE9URJWHrIP3HBEruhpLHkf0ApHlMT8xVQK9fOsxuBT31skrKr+dqGToFj3A72Ru+JWa4QV/5GGPR+0gpDEYkQ==

On Mon, 30 Nov 2026 16:22:30 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] tracing/synthetic: out-of-bounds read on empty dynstring in
>   print_synth_event()
> --
> 
> commit fd194d819ad6073b2273ec9552d1b33827c2073f
> Author: Dominik Maier <dmnk@google.com>
> 
> tracing/synthetic: bound dynamic string and stack stores to reserved size

FYI, the tracing subsystem has the subject start with a capital letter, and
also doesn't split up sub-subsystems like synthetic:

  tracing: Bound synthetic event dynamic string and stack stores to reserved size


> 
> This commit bounds synthetic event dynamic string and stack trace stores
> to the remaining reserved ring buffer budget and adds length and depth
> guards to downstream histogram readers.
> 
> > diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
> > index e2870212e58d4..4989b59473667 100644
> > --- a/kernel/trace/trace_events_synth.c
> > +++ b/kernel/trace/trace_events_synth.c
> > @@ -424,11 +424,25 @@ static struct trace_event_functions synth_event_funcs = {
> >  	.trace		= print_synth_event
> >  };
> >  
> > +static __always_inline unsigned int synth_stack_size(const long *stack)
> > +{
> > +	unsigned long n_entries;
> > +
> > +	if (!stack)
> > +		return 0;
> > +
> > +	n_entries = min_t(unsigned long,
> > +			  READ_ONCE(*(const unsigned long *)stack),
> > +			  HIST_STACKTRACE_DEPTH);
> > +	return (n_entries + 1) * sizeof(unsigned long);
> > +}
> > +
> >  static unsigned int trace_string(struct synth_trace_event *entry,
> >  				 struct synth_event *event,
> >  				 char *str_val,
> >  				 bool is_dynamic,
> >  				 unsigned int data_size,
> > +				 unsigned int maxlen,
> >  				 unsigned int *n_u64)
> >  {
> >  	unsigned int len = 0;
> > @@ -438,11 +452,12 @@ static unsigned int trace_string(struct synth_trace_event *entry,
> >  	if (is_dynamic) {
> >  		union trace_synth_field *data = &entry->fields[*n_u64];
> >  
> > -		len = fetch_store_strlen((unsigned long)str_val);
> >  		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
> > -		data->as_dynamic.len = len;
> > +		data->as_dynamic.len = min_t(unsigned int, maxlen, MAX_STRING_SIZE);
> >  
> >  		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
> > +		if (ret > 0)
> > +			len = ret;
> >  
> >  		(*n_u64)++;
> >  	} else {  
> 
> [Severity: Medium]
> Can print_synth_event() read out of bounds when formatting a dynamic
> string with data->as_dynamic.len == 0?
> 
> If an earlier dynamic field grows between sizing and copying and consumes
> the reserved budget, maxlen becomes 0 for a subsequent dynamic string.
> trace_string() then sets data->as_dynamic.offset to the end of the
> reserved entry and data->as_dynamic.len to 0, and fetch_store_string()
> returns -ENOMEM without writing a NUL terminator.  Unlike
> hist_field_dynstring(), print_synth_event() passes
> (char *)entry + data->as_dynamic.offset directly to trace_seq_printf()
> without checking data->as_dynamic.len:
> 
> kernel/trace/trace_events_synth.c:print_synth_event() {
>     ...
> 		if (se->fields[i]->is_string) {
> 			if (se->fields[i]->is_dynamic) {
> 				union trace_synth_field *data = &entry->fields[n_u64];
> 
> 				trace_seq_printf(s, print_fmt, se->fields[i]->name,
> 						 (char *)entry + data->as_dynamic.offset,
> 						 i == se->n_fields - 1 ? "" : " ");
>     ...
> }
> 
> Reading the trace output (or formatting via tracepoint_printk) will then
> read past the end of the reserved ring buffer entry.  Checking
> data->as_dynamic.len in print_synth_event() and falling back to "" when it
> is 0 (matching hist_field_dynstring()) would avoid this.
> 

Yes, the string added must always be NULL terminated.

-- Steve


