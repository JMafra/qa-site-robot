import pymysql
from robot.api.deco import keyword

@keyword('Conectar com o banco de dados')
def conectarComBancoDeDados():

    try:
        conn = pymysql.connect(host='databasehomolog.drconsulta.com', user='sysopDRC', password='DrC@22dev', database='DRC')
        return conn
    
    except pymysql.Error as e:
        print(f"Erro ao conectar na base: {e}")
        raise

@keyword('Deletar agenda para o paciente de teste')
def deletar_agenda_paciente(tipo_paciente):

    conn = conectarComBancoDeDados()

    ID_PACIENTE_CUIDARME = 16472285
    ID_PACIENTE_YALO = 16878298
    ID_PACIENTE_PARTICULAR = 16878460
    ID_PACIENTE_YALO_ODONTO=21679087

    try:
        cursor = conn.cursor()

        if tipo_paciente == "cuidarme":
            ID_PACIENTE = ID_PACIENTE_CUIDARME

        elif tipo_paciente == "yalo":
            ID_PACIENTE = ID_PACIENTE_YALO
        
        elif tipo_paciente == "yalo_odonto":
            ID_PACIENTE = ID_PACIENTE_YALO_ODONTO

        else:
            ID_PACIENTE = ID_PACIENTE_PARTICULAR

        query = f"DELETE FROM DRC.agenda WHERE id_paciente= {ID_PACIENTE}"
        linhasAtualizadas = cursor.execute(query)
        print(f"Deletados: {linhasAtualizadas}")
        conn.commit()
        cursor.close()

        return linhasAtualizadas
    
    except pymysql.Error as e:
        print(f"Erro ao atualizar o paciente: {e}")
        raise

    finally:
        conn.close()

@keyword('Deletar paciente cadastrado para o teste')
def deletar_paciente_cadastrdo(cpf):

    conn = conectarComBancoDeDados()

    try:
        cursor = conn.cursor()

        query = f"DELETE FROM DRC.portal_usuarios WHERE cpf = {cpf}"
        linhasAtualizadas = cursor.execute(query)
        print(f"Portal usuario deletado: {linhasAtualizadas}")

        query1 = f"DELETE FROM DRC.pacientes WHERE cpf = {cpf}"
        linhasAtualizadas = cursor.execute(query1)
        print(f"Paciente deletado: {linhasAtualizadas}")

        conn.commit()
        cursor.close()

        return linhasAtualizadas
    
    except pymysql.Error as e:
        print(f"Erro ao deletar o paciente: {e}")
        raise

    finally:
        conn.close()