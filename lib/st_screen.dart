import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';

class StScreen extends StatefulWidget {
  const StScreen({super.key});

  @override
  State<StScreen> createState() => _StScreenState();
}

class _StScreenState extends State<StScreen> {
  String? name;
  final TextEditingController _controller = TextEditingController();

  Future<void> saveData() async {
    if (_controller.text.isNotEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("name", _controller.text);
      setState(() {
        name = _controller.text;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Welcome, $name!'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.deepPurpleAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Star App 💫",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF020024), Color(0xFF090979), Color(0xFF00D4FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC), Color(0xFF34D399)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(
                            "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUTExMWFhUXFxoaGBgYGBsYFxgYFxgYHhoYGBgaHSggGxolHhgXITEhJykrLi4uGB81ODMtOCgtLisBCgoKDg0OFxAQFysdHR0tLS0tLS0tLS0tLS0tLS0tLSstLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLf/AABEIAOEA4QMBIgACEQEDEQH/xAAbAAACAwEBAQAAAAAAAAAAAAAAAgEDBAUGB//EADwQAQABAwMCBQIEBAUEAQUBAAERAAIhAzFBElEEImFxgZGhBTKx8BNCwdEGUmJy4QcUkvGCM1Nj0+Ij/8QAGQEAAwEBAQAAAAAAAAAAAAAAAAECAwQF/8QAIxEBAQEBAQACAQMFAAAAAAAAAAECERIDITEEIlETFDJBYf/aAAwDAQACEQMRAD8A+L3JBlnMkYO0M554PmmvOEh9oxBGP3M0XsXSIxmekj/x2j0qGxAUwzD3itkA+1NbbO3Px+ym09W60ezb057KXQdmc/NQJH19TMfegEWWX+36VZ+WS63MCThJiH1ERPhyUm1W6VtxLbJ5WU/yvlZ9FY+aZELsQ7b8frv8UdPbLEu+P2E06253hJi2QtuzA9UyB+u+9QYz849T9TGKAbhAwKzHmhgOpODHy+tLdYQs5kAzkRzO2MH/AMvRp77embbjzF0RImJLjG+YhHv3ouLoJ/Tvkljkz7RTJPXLwSzOSGXbPx8FGnaQ/le84SIyLAzOxOzUknTcOcZJOlNvN/mMOPSp0bm1m1jDkMmM4+1VwujVyzcu0SAShgQiOO9LpsK7O0IMyQ7zH9ONqltzChG6R9VN/wB9qUtU56Z7wdSMSuCYfeHtRYBqR0nmYFi1ZDq5M9gnHBPFSXYhB2ZzOD8uHZk+hneS3TlgyQw42OXt8014dOEnC4RlmQiRDGWN9t6OA14QAgLLC8xAjxazDmZpG3+U6cDKL58znqd+wA4MTRp5/NxOxngy9sH7an+HbuyzIQRFxETJES8duKOBXcs4l9zgzV2toXC3NtoR1GC0Tq6fIYxP2JpETfGPlHOY7kfalsDJkn7xMDnOYzxBSpo05Op9IWJM/pQabjbuOwx6uKUTsfT7j3qdRM9MxLv2nE+tIIT6ztzVuo7qBO0TD0v5RXAGJzsd5qNXphggmTI3mDCkeX1j6ZBLyyDp6pgkY3m6UT+WOnfOWgxfbj1lkz1QFuXgN/XeeKS2fj7Yj/ii/wBJj1/r67U4qszd3N5jeEng39KQTet90txm7zPlH3iR2zx2qm49Z/T/AJp7tMGFjP8Aug7yYY+tRbYTjP229/SkC9PtU1MH7aKAjStJJ259ufZo01iB3MzH8suF/TlxUev7mmzbh5PTZh/SKAbJnqJR2ZYukRjaScPD61GnnCxhjtMO/vtStv2prU7O2dt+PiYphOTPoTjZ4PfBUWHYGcbD9O3v70xZPIQKSRPpISrxP2peneNvXf6TTI+paque7L1MMfmT3PnG9Bp3QIe3EuDE87THeoBheMD85B+n2prLVgBVYDfLwHdximSXpnGbe+0neGYX9UqbpJybZD3iH9edj4k3OoY+ikswpvuSj9op+u615kwdwKqQF09Kds3SwZ2Df7/Zp3BBBmJ52BBMJnb13aV023kHG1wuRiIe1F9r2YZQezz6uDPMVUhdJdacxzg+3w+/D6U3S5It81uMPGcN2RkifcMObOsujEJH5eC0zB33uXvPeq77cG3MYhzG7yY+M+tOwC6J3k2GMxnzNpdh9FzU2bZ5z2NziIdn6+kU5pcyMBIzM8mMsRLHD6U9lhLPZ2yEjFy27FuFMvlSnnIqpMykTLthnGDaP7UpbPHVsBCu+Nt+0TOcVdfprAgSKTiTjLGMd/7KaV+7OxyuYuLujGTJMifFKwKzUVBYgLd4xOy8HvSSZJjOOZ936x7012osDKEgdp7fNLYb7GHfZ9u7k2rOmXfEGOefn7/84pv4Xl6oY6oGMbDHcam+3vickB6/Sm1LW7KynqsDL9JVx3aky2tsky2kzEWr7XI/c9Kg05luYwswu2x8sHzRZew4wkO+Zeon5tPpVZbmNn6Z/pQB0MdW1sxPE9vepsQdlwwSmU8rjdFH1irPD3Rd1W3/AMNHDN2Jws2zd9BpbNRtCID2tYQjZO1z8s7lI1e8u/MqS5Dndz+rw1HJP/P35qxLrknK9INzHAWyuAiDtFJjuneCfpnP2oCen9xUU3Vb+7f/AOqKAS671/fNW36nSdFl62XdF1xHSdZa8ctrdcTzVfTBMjt35nJ9Iz3x3qW2Ixj6/E0BNts5bjLGXPeUyx60FpHbbf8AftUaQTkxukxJyS+n7am9nPd+aZAtn/2fuau0L4h6S6Mxdm2M4j3Z96S2zEzzETmYch2xU6V8S4lkyDi4Rc7Jw7m4kU5CVveIq9ttw8Rk9eQlfTL32xmfD29Vw3T0kF1wdUW7GJPYyU+hMl3UWwLOcIMWkDlgD/cSmUuQlV1r9DHtv/WrLLJ36pjywTKbGXB7TvtT2+HubbrwubRBYm06uqC66YLnpYOYe1OW3Rja3LAeXzB8itv1q5kleppxdw4Jhd07pMkw8SPFTdbtCqW9o4VnOYyT2OKstuslWY6h6cZOrJ6YqLbSJmHgOMMcz2Pn4rSZJXbpdhT2zv277c80mpZE5ZmM4cdzMcY/tWrw1nU9MC3YCG65Yk6Y52OfzTHajDOAg/T4+3rRcg7e5OpwdNoxsXSW3T2Vc43q/X0NS11S6y2y6ZutiIW7awNs8bRWe+2MTnfZMQRuTEL74q4EtHpgn80YXCE9yZ+aeMi0l1hERMCOAS654bXqvI77Z+ct3M8ce/bNadWXzTbnEHpzEQcbVXryy7bRMTEY47Jnmp3BKTVsz+YYDbzfyjie3JxDVd+/VGFcfMx35q/Ux1MG6QssMyZc+++zShayYgPzHL3S5/TjisbFK7tuxk4l5z3y7x6ZjCXXYAxuMbsxhq3EQ99w+s/G1F1ikshnpUgW3pm33CNpyk7zU00X6N3QXxjaQYmXdiJwx7Paqrb0ZMXd5yPfferNNem4l6SFOoJclr0r5k6uBQXbLSwJmJz9j6Z+uPWlQrtwLITiP3ximuvOkOkmZWX6Rt3+tTp6qSExcdN0YkkYmNpLX4qdE6bsltyO12TH+1yezn1qTIDPSyTubHpMsc81C4MHHq43n0anobZ5gzh8s4z2Zj55q3xWrZdd1W2dB0k29XUdXTDdN1uBc9OYmJOAy/8Ad/8A49P/AMP+amm/7jT/APs6X11v/wBlRQGdee/7aa6yIhHHZj2zyfud6nTsYYyRLsoDE+mU+tSnlmIhgTaTKsu+1MjW3yxsKc4Pl4ie29G8q5xumwPf2D6FRdcO5nEMrsRGXtH0qZ8v2Nj1zGVy5f6YqQim2XIEevEemJ+lPbd2jaOPXvUt84jGUNgWNo9qt09PrZmVL7mCE6RWcAbTviaqQlBEevH9avjG0YHLLcQdj3fb2pPrLv2jEe/2iOZxYp0kG3VO/MEpscbfPFXIRdTFzEAwwMgOQnuTGckI81o0XptEbi+XjHSgTazPVMmDGM0ltsz029XSTt/KTKx7mfb0idIFTv6xjfOPStcxK1bzOR684yXG03bjPUx3PoxZ5uq5nCqOW5ndRzLnvDDmaqstznHdeJ59e+MvatdtgK3kg4t2H+aGGQyfWt5kmRSIckMTwqZcZxxTtttt0O0ZSL8/6em6E2JnE3doqbLiVbVtP5T45duX6d2q7PcMc5wvEDDzxj3hmwDw45nnf15rb43TutvuNS24viIut6OkvJbm22H+aQ2iNzFLozclvlWSHMWgIwTEOLl6Zm3jM2eJhmbbuothnqkuOkm5uWPsGCMVec/QYtRMlptMK5jtxPwSy/CXXqjc7AG2AMER2q9iFmHaDDET1bdMYDec7dqupOHyiTO0r+XsZ+73rL5IIqv05u6bkGUkCJzH5eVgnj4xVarEoG04x32y4u9cY4q1sgzySYzBP2f32qHVx+W3YtEIwEODDc83IuJrmsWq6wuxaQcMzdDOWZHjEfFLaLicxc4M4GZjMRa+gK4zTtu8YjO4YkMSyvt2nhiNN3mIgI5fMMW8Dic8TUmFH+W3L3RNufy8PDv7VXffxvkzGYCAHj19jtVt+u822ZIYtBAtDaInmfzTKtEMl0WpbAxtKKSO/wCmKk1A3AkoISTEnGOd5ptSIMI+VOBIhu95P1pta9uRvX8sG7AHlAXB9jjaKr1HbM49cHbP1+akH1C+27rWWZ6pLzqQuzcKN3mFNxc5mqX6vz6fferdbUfLa/yCB0gkq3DiXK7z/Sk6kZjeUkxmTH3+lBk6LuzRTfxbv8131aKAYvYiWJlJgkGGO8Ln1aNPEMDnZ59GGYqdNObZ+UjP7MzvRZbsTE79j1qpCNaEPvjvj0nBnfO3vURHH7/tTWmDY9efdq3TsfzTgQmQRR6d89Pl3iDbElVIRXT2YQTCzCgdUId/pJNRxMz+uA57f2+rG0TO+M4/5qwIXA4hMPszn029SrkItsDIscTaZ23tlN/erbTM5mBMbuMR23+lSJybkPfhm14cfRatuttLW1E1C/cbU6doIzuXZlHHu6SEqsuNrsnTB/pm6VITqYnDjzelRp2ZgmeI9fTvV+oXXNt2PNPY2cyEH83b0OKe3R8lt0zlE7dvqH751zCM6UecPLkHJ5gFhjMLavv6lWaemHVbaN0mNjJH5iLpMuJBxPap8NeW3WplP9O22fXdPitOnoZyD1dREIyDaesdT3y252rpzkSMNkt1hd1XWkBZ1JMrd024enqbrk9bn1mu+xIIhlmbTDbc+UmZMenauh/AVgfz+VFC30nJb6ywFZtQt/yhAGNmC0z9FfVaWscp+R4fTskiemCSRu2OrpwG8xJgiZ3rR0XKKPTkAQkLuq62QgczkdzFN4K7PTc3AWoFr1W5dmVi1WVzkIrfd4ctt3mB7Asv5cykW25g7VpjM4flxNa02B3PjfCQS7Z9KyXnMRmNpNsvOdsevFdHxB7ZJgzHHxdj6XVjuCIZAWc9w2t7kZ+O1c/yxPFOABtLYl6iZumEGWIxhDnnFRpY5BjCnV0jOUhzDhymEhCJB49duZxtRddDcHVadllxxcwYy8Vy2GzvOPScyfTHFVh+/rWp0gDqHJO8cu2GcQztvVIptchub7427Pr6VnYZN2bRxnGdjLt7tSKdLAmEmYi1SGE/vttVmpptmHD6PG23x8npS6JcxbbcnVJB1bO4gZmDBM4qTV6qRbCyWgz39M7BBx7UhdENsjn2+PirrtTEbW/mLYHMRu5jeqrjlnMsxv8A8TOangTraj+Uks3LZYyfm9VOe0cRSdGSZDf1jimt1NuWSJi4xsdKI/OPSldNFHc7RvvlmkZek73f+J/eiomopH1qL7urqGLn/KRlwgWxvMQUOlEY3PblOd82vpTWhKuf/e305p7SEjpVhEymU2nnsnbac6QcJbbEZz6Jj5HD3KtssJi5gMT2j2k+Ki3SRhE9ORPSrtTSxanY6riXzXN2Lp2uASNnpnO9XIXFWcLnAZzgIN+wH0q3SYg6iM3QzHUDGNp7e5OJq/o802kRF3lm4tIGXd8uzQE5mF9fUlu/X4rWQcIaWOpRyev8ohhgOI3NophW3pUgHpEnHVL0uYZnOJin07W67mUgjdXERlVlPmjTxtzajx3xLzg2325rSQuJ8KjdK5y5mOr/AFQmGImcSdqa/Q6L4TNrDnE2752nbuU2jbNsL5XAyeRW2bukzsbc1p0TFoxd0+YLlLWemQJMsAx271rmFwWE39WIlc77/mhQl3jbP02eG0+pJLcob9OVUuwZ3dhxAG1UaNj5vNJnfnl3MLB2+9dbS056Dpl6QOnPUy3dsxIJM4iTjqzGmcudrWeWIBC527zhJjkhDbPtRraHTaLOxLJBJ5c9LDFrzybZr0f/AG/Xct2erDEARgwW7BDAZCOZrj32xN0EsxM4wKnr9qN5aX42fwdqdZBJHqzLiHc7+1WamqNs9YIHlhlld0IeJV5O2ENAGeoYjHUtrH8qn8vGHbZyNV3XRiISdoutwRt7hmfWsvXE3P0o17lI4MpMDAZh/m/47Vn1zpgkuMJyEkwT/uzjKcxNbL5bktH0IFzHpjbf2rJdpuRE/qwwS7T98Vju9Z2Muruzh5335mc7n3pYw7cbxPO3960690gZi3Fo5w7wbfmn3mo0b21mLVhPMDbCQznEEpGZjmsKXGN09gTzeu2UysA4n5KYtkAmYc52zgObcKsYp7EEzBibgW4/1BJknaY+zVdmmvE4bkMsW7t3pJz77JOdhKbNJSAd/gxc7/D9GlvvlmAwRGCcZ/X5e2Kv07XLj2xMoh02ubicMTGPSlsuBtw4ulYGTGOi7GId8M5qLDZ4/e457zt7TT+I3EIxa8f5bckBHf8Acs3aQR5pknBszHS/BM+pVSVIPaNwsGLVVuickpKTdkwTjMc0sgIiMEYH3ZxHHfC/J0cf8Gffnj4qNTLO23b+hUmqiipiikbbbosTDnqj/wCIN0ewi+9FpV+lpWsqptOBy3c5lIlxmcRzRp6UxGVYLQW5nsB8d87VpF8RmYVG3B6ZZmM8vrVnSLtse0xv9ats8OjmEIYLjzGMHrH9e1PpaXmVIiVIOBxC59t6uDyNPEYtkeRV9/T2jantbgMz0pDAwywSmDd6dnOKd0wui9wf5Om4FCEBh2Oc8s0/V+YHDEnCn/M1tk+KbbJ3czzMben6RVv8JPK2vVhMZCF25ERqy+3f/d3FZ2lPzbbnf1oLPLwS7TnGfc3+zWsLhbgYheeCAmSDjdYO9adPpwPmgDtk2z7Qe1FulJcjKZZlUYnO287xvzV+jZv5ribeMdXmGH/TIvvHatsn5N4dxETHsYzyGXbL2jaup4TQthkziI+JHttO/eqtCbmL+kygpBajICbGf71v8Lp5C42+Zlchz8H9K6JyRtjLX4YtMXRCbxkw9PM87TGDtXnPGeA6Vl/meOB5nEzE7m/bPc8Rr/wwbjG8XHfn399q4XjoLvLtPBC5wx1RtGcb/NRq/bTc+mESy5L7eubZdybrjCPbZ2+1Vt4jABHOUz/L9qs1/EN4DE22gIQ9Irxvl57VBDbAZYkzw8Z2fKw8nG9YWudTdbbiWdpjqbo5MgY23/vWe61j+bpX1iTeOFB+/rW2+31Uh3JLSGQFzBGcRHDWfWtwEomEcG3HxaTPNZ1FijUCJtx0xLJlkDpAxiO8wtV6t/V13RbvJgIFzARnFsds9609MinTJbL19OYuPyeuTG8F3FZ7tImFiAl3mXg7hdtP8rWdTYzaminlSInDhwebfPG3fao1LJnmIzEGYjFaGx6XpFsEl5mLoV4/m+O9JqaMilv5S1YZi27AvqsdocQYDOp4r0r21G1S61ES7A2s2tvaGXejUtWJzu8SyyzJn5rToWtoXW7SQ3WhnPfEMXfR7V0PCeDGJBwLLNoXEi9OSDMenxWda5x1w3w9vll6VFZTpSLnyoYcdIZm544zX24Mfee8z2nH7a6v4r4QtvuDYcc4XvBJCZS31BxXNtgTeBJhhj0eH1qE3PFelqNsxicL6SMZ9Qfil3iAnb05hnvn7FXERdE2+65FItYN8TLBj2p77blLXp8xbFzbB02kCJbMEIpu2sylTS4r/jaf/wBk/wDK/wDvRVFFI+OrZoKT6gHKvB+vxUFkQ/0j9larbEtBt6b7WLmSeobvym4RvvkHEhUaR1uHNzupaKu7dcgHMuK0jXyg0+m5LrYTqIREYTYjI59zMlPpbYMiMzmMkRtG3Dt2kq4WybRtmRU6fLdasdGoLjM+WDBvBT/wiSVTOYbYTjb/AG99zacXD4UsEOJLk9N4EDDj2ybVY6IMCIgybnYYUlxMLE95KTTsOZ2xjd7b4963aWnbdm69xbL5WWPKWiSbFvmTDdWkp+WXdkDfYx9irrrIRJhMNxuGOeMJFNcMkswRiME7SY53zuVbp6YEjkR3xk2ht3nmYxttWs0fkhpkEO++fbywm+XuNa7MBHVdjzDaAGJBFkl5jvutV6T/ADY4wkzlnG0d/etBowb/ABGZ5Ht875rfOj8ttniAtCyTp1G/qti3Ug2uGFs9puhZjvZ4DqL9NVS0YFSCJ8vaYwlY7EbpAx8+0Tzj71uE6TpI7M+aUhl7elaStMxo/GPDTZntJ2zkl+Jry7ct0eVlcHlDq2zahBhCYPrXV8bff0PUrmOZ7D+n0rm+JbVkhALbSUSOWeVl7ZfiNaG/tZd4OOkWBZF8wRMTbMLJs1Xb4dFLi7aIzbsRLPZjHomK1aN70wwyBl25kzHf71ejhsuBLVW1uEym7E7n5Zw+9RSuI5l+hOLbVYZXMhkQDywSzLWfxVjB5SEemBiSOq4Zy+XMzEuDFbtTTJB9N0PgZT1zFZfGXEwKDOeOmeDc2ZpVlrLHdoXN3R0vUCBaBdgXMGcTK5iqf4RbF3lYRBlLhMmMYknJv7xo1dMjqw7nSEbRDtEffDS+J0+kjqUl2/I4tcM77SR/KZeMazsYTTO7HL0yym2HOTGfWOKXULrRs6pOwzbmFffFvHHpW7+BdbfLb/DjcZIh6VC5m7MyE7PZrLqn5Xy5NiJIU80B5sT9Gs6nyovuItOTmXbtDtDPvNXafiG0bZjOfjj2/sdqrLcT24mHPb+/tU32RtcefcUxna7tk+kOJgzqp9H8dfpxb0NzNo3lwWxqZmIWbTGWH0qjxXhW2y27i8ei6bfNba9L5CW27qn8ztt6q6e4ZSZjJBGS43Hv7bzQ6cW/lGY82fKizb2VI74ioov2ou0ktFt/MTbdnILaxw5E9IaqmEQ+uTnitAxERIzkH6iZ+fal6ZWYN30nt81FLjNFRV38P9zU0DjV+G3amrNp5LLoL0YLs7M4tJznEfWumWWNo2ty+0Wm8Q5bpNnGzvXmvD+KLAcr/lZLfXZzukdnNd78C1W7TtttkCLrm1bS6+wXYM3WWznaFpY01ze/TTbpQSOYf7QfDu1p0dBBtbSVFbm06YtuenqdrkfyyZthFCG8R4W625tvOm43ndnMzPmkZHnFP1LvCu+xO+Xu5ctbytZlRbbh2+//AKq27w7apd5UYbWRPWI49xyVp09Ibrj6cT29J53jfO0y6dqYIeewQbSzMz9qfVTKrUshxf1TPmJzChMkkwPyVboFrhneVHNxuzLAkMQZmi3Sl237d3bFWaWk7ZM5+/Hcn9auaV4VlndTfMc5g/Qq/wAPaOGc/Tnf5jHv2rVo6d0vsi42ZnMPE53qvV0XCETk9cv05xWs0fhq0bVQF8xDg/Nb+UM52tZgcuKr8Rqeby52md87ETLt7U2j1T0xcXGwEJcc+iRntFNpaeV5xjh3nn9zWk2qZUa+pzd2x2nmXn74rJqGYskmbXEYnAuzscblavxEJlGINnZnszxJGO/es7ZLc9UkzPP1fd5z9KV0nU+2nRDp6YVcRPliCFutd5jHfmls0xkjI4Pr1Zz2mjwt6LlcJgdt8/IV0PDeGSw9YMEquYGN/miaV565WvaH8pM+9uH7iQZn3rnZWAtZWTpNsLDv/Lw4z3Z7etoy7TM7sb7fE/8Auub4rSux1GNw2PN2DBt9qjVZaw592jd09UXdKpPGAx7gn1KPF6WyIm1qG5aHcmc8hWvV0rW0gMBKz1KuXeImNu5vlqn+DM4YImYnLHzvUdZXLAhCepEMHrPxS3AOOJhM78M/PH9K1tlwhsmDiMzv7u9VmyBvviWCP6k/8VnaXlms0npbrbbpt/M72ltxAOMKyTOfilvstQILGVXqUhzaFrmAHzZ3J9dHXdCdTFwdRLCW7T3iMdoqq61d3H7/AL1naXlm1LWOpy3KrK55H12fk71Wae4sEPrkGDHdgn1rdfYdUza4EgEmDDakejhJHem8drGrf1dFmni06dO3ptwB1dPdiX1ai0eXN1oByxGJ/wCPWm8G9WlchbMDcuX8wASMM5khifaj8Tt6C4lxI+VhNmcMRvmPes/4XqFtnmSLl6c5xKtwbRiotLn3xd/B9T9/FRTf97Z2u/fzRR2K5HEbbbVHKO5DaQksJF05Ix816X8O8Y6lh4ay3Tt0yXVuuuemBx1XYtnyisxBbk48wJbtM5+PQ5mtfgGwSbC8Cb7bnoE4G6c2z03QEtR1nm8r3NjbdqTbbbbZ1wBDbDv0XMjp9luf6txbNkSxasH+7Ozdt5cwYkzmsX4T+LW6unp2lrdqWWhFttzbAoWqwEHTz/NvwdW3SwClrlhO4YklZ7bHy1rNO3ElnYr8Nal2xsiMRCZFdsTmrbdE6VnZIxvJn2jHvLWu7Qnqi0s6Q8sXSxFs5N532JcFBpnTEsyzb/L6f/Lf4qvTWZUA5knEZdsz88/Wm07JNwg9ZulCJDeHng71p0/Di28ykwS77Ry7fWpNLEdqr0vyqts8vss54YiD43PStOkyqwyBsbEB9j7Upo9s/Hp2+tNaRlN5CZ+vqlXNn4T/AA5xNpvK/mRQiZz/AGmnu1PNNxMJOZ6mczcP6U9l3kSLVUy5uInb0ZzPY7U2poILA/EH07bfSr9nMub+JW9XSW7oSd8v1fvnFUGjaWTMqIjajYl3DiWDf1+mm5kerZIQDqx+VlMxBtv3qoXJLEcs4Ngpe0ee0ttgmCHE5ftwf81r8NJgufjHHp8n1p/D+G6nNzsAudgOXYP0K6Fvgs4ycMJO8MTjB8UelTPGPU0Lkll7/v3rD4nQIHGe3v245+K7mtoROz0o4McSXPfNpzz2rJ4zTd0iZfTtg/e1V6TcuBr6YEB6rGeSB7bO29V61uOhLbYt3DqlmRluxOCTY4yz0dWyBiJ29eOPiqPEeE6emUS6GLWWO8/yrnDk5O+eqx1hzbbYbUQC4RQY2y4yenptVVtkl35m6DpZwQ56sKnTPat91ofl5GRB9PqcMEVVqaO/S4Oc5kJJgxviO+9Z3SLhm1NO0st8oo3daXMIJAhtbkhxMvYrNak5tE5Nh3jbJue8VsdNH4prri2xm22LS65UzkJlNwjHaWotLw59+oEW3lso22DhmZkiOp33nc9KbW8I2XNt1rbdbi4u3Lh9scY9K4X49q9Ws2hdbdpMG0LJFxiLT1Vny94PWeA0XUsE6W/NgW3NwagTBG/eD+9Z+k55q2PNf4i1brdMC4bb+luhlZ6kLvoPP5ie1ec0dRteoYTZrb4oNXVvS003L0nVdkFQxhwzPr2rAkYpOfd7erP413f7FFV1FJPV143XXJbG6loxae3AV0fwr8O/iaetqXHk0rct2oacqeUtW16riF6TfG3OHwWtbbdLao4gv6d+Fjb3xVupr2EdFsXTnnphcWKsiJl7c70HHuv8L6eik2WuloFwW9d7/F17u97ptsWhgPyzdd3I9D/CnhtZ+hLvEz9eK8n/AIN1NPT/AP8ATU/jamrEaWjbbdqOnZjzziwkutI3N481e/s05tlOlc9Kihj8xy5Nl2felNcen+mkuGC4bo37uVld3PetNll3QgEG70yk8dUY2n61q/gEbZlnv7xER/z6VZZoHz9f02d96qadPlk1LG522MBnAc/H6elWHhfWWeMG28ufiK22+G/p9z/1V2jonUenO3zL8VU0OOa+FjeHZPU3/cVTraXpn0+1d3T8MLLvTvgZ8ySzsmIqvRvP23Iy2vS7xBJPDGKut1epOpXHK5ng7YxXZ8X4LImHiHyhOANzM1zfFaDjeSZxj0Z5p+lZkv2zeN8KSNvukYkncd6xGjvOPiD5+m1dbw+nO8p67x/eqdXThV6lZ+SIyzMzxR6GsKdHTyZZd927G6/GfitVvjdTpIfyvVsKOYSCenuepVWn4dcO++cYCcLjjarNPT2e1L2XnqPDxKzJg36XO+M4ylT4izqOMxidsxvwZ47+lbbdFQMFofG72zOOc/FV+I0pzHfARzw9889qubZ2OHboLcNsD1ERdEPGVk9543rPq6U7n09+fWuzqeH9mMTG+XEO58Vk8Z0adv8AE1LrbLRJuYt+i4nbB6VN0iz/AG5kXSQszI89SmR743qs8Jc4BxE9h4n5qfD/AI94PVu6bfEWT/rmyV7N4Fz7d67F3gMqbTj2nGxD71PUyTX4vXA17bbLOu7a1yuQlA+7R+MaCeHvv38kYOpNgxg2hmdt6o/xv4vTt8Pq6M+YdNuOYvVtCdmbR5g4zXi/B/4i1jT1dNubnVgM3eVzIWmHqkIZjiKm1h8nyzNuWXw+l5w1bL0/hradNzLF0ITa9PVMtrw70ngfFukahBcXWx0XRCzAtsMoSkQjGdxz+G17tPNl7bO/SoxnmP071TKvdn71PHD1ov0G9nTsvbVuLZ8zgnNwQoZazRV/h9e6xOm+63u2qMOE3zj9aq1Aljbj2dh9TZ9SgqWiiigm7w2to23WN1l14HntYBerMQynT7Z7VR4a4m2264LRnqRx79J1ZgPTeqCijh9fWf8ADv4loaWhp3ad+ndq6tvRZpF92pr3al0Q6ir/AA7S41BekGRgwV6n8KNS7SLr77L7rjN2l/8ASiclnUTcSHmnMV8C0tLmvXfgv+O/GaHTbdca2naFpZeBFtpAW32gmI3n2qb8WvzHZ8H63OP26/D62WMBOD+varLdOWY7+k/SvKeE/wCpfgrvz262k+tpcZ3hsVx7Vv0v8dfh9zjxJb/us1LT6tsVH7p+Y9GfP8OvxqPRWaXl9o+iOD0p7bZg7fON/wC/1rn+A/F/D6zGlr6Wp6W32t30ma6djHvR7XOWdl6fTs4rdp6ZismleTmttmpBNVNs99Rf4ecGK53iPBwTmef3FdQ8TLPYrJ+JeKtDquuLbTduekPdcVXvqcXUv25jowevbfHeaya9vVdPTE8Zaq/FP8XeC0LmzU8RaXQKWl17CCfkEyI1wfGf9RPA29Rb/F1EYOmyC7Ls3JjA/JSnV35/jn51Hqf+38zhMvc+M7frVtnhq8J4r/qlpFo6Xh9S696saiW2jkHyqrsu3aea8V+K/wCLPGeIL7dTXuLLmXTti22JktwSh6rtmrmbXN8n6748z6+3078Z/wAceD8K3W9Tq6lseTT/ANQP506TF3r9a8f+Nf8AUzW1APD6Zo79TdGpdv5ehSDGXG/pXh4l3lpjTrSYrzvk/W/Jr/jZb+P+KNV1/wCPqfxURuWZHjpfLHpEFZPGeL1NW7q1b79S7vdc3PxOx6FHRUllV4c/9W/yj/tzpHqtZmbc9REZZIhnELszGJ7H4T/iPxPhi00tS5ttcWXrdp9L/K2N0BziHLmuTpg7O1UX+K3DalcyKx8l79LPHfimpq6rq6qal3MkDBB+WNv6EzWMuZnmoorJdtptS5VVVeXdpSiikQooooAoqaigCioophos18RFS6lZ6eauaqLmH6qWaCiKAia7/wCFf4y8doNrZ4i+4tjyai6lsHHmyHslcGppWS/lU1c36vH0TwH/AFX1j/63h9O/O9l12nBGwPVnd3rq+K/6taUpp+G1G3pYb7rbXrjA2k+WYl6pr5ONNNT/AEsNv7v5pOde88T/ANU/F3B/D0tHTeWLr5x6pHfn+/k/xj8W1/FX9evqXXvA4tt9LbTFpl2rnOqUt2r2qpnOfwy38vy/J/lVpp1ClU/xGlmquv4Z+P5W3X0q0g01Lp84kaYue9KVM0Bp0tfvVfi9c2taouvpKd3ecKfHO9NZqJMc0lFTWfWgooopAUUUUAUUUUAUUUUBFTUUUwmpGlopg/VU9RVdFHaXD9VT11XRR0+RK0TUUUBJRUUTQE0VFE0A1E1FFATNQtRRR0cFTUVNSBRRRQBRRRQBRRRQBRRRQE0UVFARRRRTAooopgFFFFA"
                            "FFFFICiiigCiiigBooopgUUUUqBRRRSAooooAqaKKAKKKKAKiiigJKKKKAKKKKA//2Q==",
                          ),
                          radius: 50,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Welcome",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: "Enter Your Name...",
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 20,
                    ),
                  ),
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 30),
                Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SolarSystemScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 60,
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "Submit",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
